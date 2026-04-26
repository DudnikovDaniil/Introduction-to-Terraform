# Домашнее задание «Введение в Terraform»

**Выполнил:** Дудников Даниил

---

## Задание 1

### 1.1 Установка Terraform

![terraform version](screenshots/01-terraform-version.png)

### 1.2 Docker контейнер после apply

![docker ps](screenshots/02-docker-ps-after-apply.png)

### 1.3 Секрет из state-файла

**Ключ:** `result`  
**Значение пароля:** `mR98d0jlRg6TmwiK`

![state secret](screenshots/03-state-secret.png)

### 1.4 Ошибка validate

При использовании `environment` вместо `env` возникает ошибка:

![validate error](screenshots/04-validate-error.png)

**Ошибка:** `An argument named "environment" is not expected here`

### 1.5 Исправленный код

```bash
resource "docker_container" "nginx" {
  name  = "hello_world"
  image = docker_image.nginx.image_id
  ports {
    internal = 80
    external = 9090
  }
  env = [
    "EXAMPLE_VAR=test"
  ]
}
```

### 1.6 Контейнер hello_world

![docker ps hello](screenshots/06-docker-ps-hello-world.png)

### 1.7 State после destroy

![empty state](screenshots/07-state-after-destroy.png)

### 1.8 Опасность ключа -auto-approve

**Опасность:** Terraform автоматически подтверждает выполнение плана без ручной проверки. Если в плане есть деструктивные операции (удаление, пересоздание), они будут выполнены немедленно.

**Когда нужен:** В CI/CD пайплайнах, автоматизированных средах разработки и тестирования.

### 1.9 Почему не удалился образ nginx:latest

В ресурсе `docker_image` установлен параметр `keep_locally = true`. Согласно документации: *"If `keep_locally` is set to `true` then the Docker image won't be deleted on `terraform destroy`."*

---

## Задание 2* (Yandex Cloud)

### Внешний IP ВМ

![vm ip](screenshots/08-yc-vm-external-ip.png)

### Docker ps на ВМ

![docker ps on vm](screenshots/09-yc-docker-ps.png)

### Переменные окружения MySQL

![mysql env](screenshots/10-yc-mysql-env.png)

---

## Задание 3* (OpenTofu)

### Версия OpenTofu

![tofu version](screenshots/11-tofu-version.png)

### OpenTofu apply

![tofu apply](screenshots/12-tofu-apply.png)

### Docker ps после tofu apply

![tofu docker ps](screenshots/13-tofu-docker-ps.png)

### OpenTofu destroy

![tofu destroy](screenshots/14-tofu-destroy.png)

---

## Ссылки на код в репозитории

- [Основной код Terraform (задание 1)](01/main.tf)
- [Код Yandex Cloud (задание 2*)](yandex-cloud/main.tf)
- [Провайдер Yandex Cloud](yandex-cloud/provider.tf)
- [Переменные Yandex Cloud](yandex-cloud/variables.tf)
- [Cloud-init для Yandex Cloud](yandex-cloud/cloud-init.yaml)
- [Все скриншоты](screenshots/)

---

## Ссылка на репозиторий

[https://github.com/DudnikovDaniil/Introduction-to-Terraform](https://github.com/DudnikovDaniil/Introduction-to-Terraform)
