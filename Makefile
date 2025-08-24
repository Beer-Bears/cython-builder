.PHONY: all build-image run
IMAGE_NAME=cython-builder

all: build-image run

build-image:
	docker build -t "$(IMAGE_NAME)" . --no-cache

run:
	docker run $(IMAGE_NAME)