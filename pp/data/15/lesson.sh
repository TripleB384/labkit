L_TITLE='Containers'
L_OBJ='2.6'
L_TICKET='PP-115'
L_FROM='Jordan Kim, Web Developer'
L_SUBJECT='Ship the landing page in a container'
L_BODY='New plan: we want to ship the landing page as a container so it runs the same everywhere. Marcus says use Podman. Learn the basics, build our own image from the Containerfile in ~/linuxlab2/container, and show me data that survives restarts and containers that can talk to each other.'
L_CLOSE='Landing page shipped as a container, with volumes, networks and security understood.'
L_STEPS=14
L_STUCK='• Error pulling: Forbidden / connection refused: The registry is blocked on this network. You can still do the build lab with a local base: sudo apt install -y busybox-static, then use FROM scratch and COPY /bin/busybox.
• Port 8080 already in use: Pick another: -p 8090:80
• Error: name '\''web'\'' is already in use: Remove the old one: podman rm -f web
• '\''short-name'\'' prompt asks which registry: Pick docker.io, or always use full names like docker.io/library/alpine.
• Want Docker instead?: Same commands work: sudo apt install -y docker.io, then sudo docker ... instead of podman ...'
