# velocity-java-cicd

Simple Java + Maven + Tomcat + Docker + Jenkins + Ansible project on Amazon Linux 6.1.

User: `velocity` runs Ansible and Jenkins context.

Host: `node1`, `node2` are Tomcat + Docker app nodes.

Pipeline: one-click build → compile → test → WAR → Docker → Ansible CM → deploy.
