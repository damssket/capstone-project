resource "aws_lb" "main" {
  name               = "capstone-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = [aws_subnet.public_a.id, aws_subnet.public_b.id]

  tags = {
    Name = "capstone-alb"
  }
}

resource "aws_lb_target_group" "page1" {
  name        = "capstone-tg-page1"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = aws_vpc.main.id
  target_type = "ip"

  health_check {
    path                = "/health"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
    matcher             = "200"
  }

  tags = {
    Name = "capstone-tg-page1"
  }
}

resource "aws_lb_target_group" "page2" {
  name        = "capstone-tg-page2"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = aws_vpc.main.id
  target_type = "ip"

  health_check {
    path                = "/health"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
    matcher             = "200"
  }

  tags = {
    Name = "capstone-tg-page2"
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.page1.arn
  }
}

resource "aws_lb_listener_rule" "page1" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 10

  condition {
    path_pattern {
      values = ["/page1"]
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.page1.arn
  }
}

resource "aws_lb_listener_rule" "page2" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 20

  condition {
    path_pattern {
      values = ["/page2"]
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.page2.arn
  }
}
