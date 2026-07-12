resource "aws_eks_node_group" "this" {


  cluster_name = aws_eks_cluster.this.name


  node_group_name = "${var.cluster_name}-nodes"


  node_role_arn = aws_iam_role.eks_node.arn


  subnet_ids = var.subnet_ids


  instance_types = [

    var.node_instance_type

  ]


  scaling_config {

    desired_size = var.desired_nodes

    max_size = var.max_nodes

    min_size = var.min_nodes

  }

}
