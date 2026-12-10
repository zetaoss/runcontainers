//go:build tools

// Package main lists the modules a runbox Go program can use, so go.mod requires them directly and Renovate
// updates them. The image builds it to fill the build cache and does not keep it;
// bob runs go mod tidy next to runbox.go.
package main

import (
	_ "github.com/cbroglie/mustache"
	_ "github.com/gin-gonic/gin"
	_ "github.com/go-resty/resty/v2"
	_ "github.com/google/uuid"
	_ "gopkg.in/yaml.v2"
	_ "gopkg.in/yaml.v3"
	_ "gorm.io/driver/sqlite"
	_ "gorm.io/gorm"
	_ "k8s.io/klog/v2"
)

func main() {}
