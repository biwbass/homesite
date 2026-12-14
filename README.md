# homesite

Personal marketing site for Jordan Thomas — software engineer & bass player.
Plain HTML/CSS/JS served by nginx in a small container image.

## Run locally

```sh
python3 -m http.server 8000
# or
docker build -t homesite . && docker run -p 8080:80 homesite
```

## Build the image

```sh
docker build -t homesite:latest .
```

## Deploy to a cluster

Example Kubernetes Deployment + Service:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: homesite
spec:
  replicas: 1
  selector:
    matchLabels: { app: homesite }
  template:
    metadata:
      labels: { app: homesite }
    spec:
      containers:
        - name: homesite
          image: homesite:latest   # point at your registry
          ports:
            - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: homesite
spec:
  selector: { app: homesite }
  ports:
    - port: 80
      targetPort: 80
```

The image includes a health check (`/` returns 200), so you can add
liveness/readiness probes pointing at port 80.
