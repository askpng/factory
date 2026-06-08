build *ARG:
    podman build -t {{ARG}}:latest ./{{ARG}}

podman-save *ARG:
	podman create --name {{ARG}} {{ARG}}:latest
	podman export {{ARG}} > {{ARG}}.tar
	mkdir -p .save/{{ARG}}
	tar -xf {{ARG}}.tar -C .save/{{ARG}}
	rm {{ARG}}.tar
	podman rm {{ARG}}
