# STONE

STONE — домашняя серверная лаборатория на Proxmox VE. Я использую её для практики инфраструктуры как кода: описываю виртуальные машины в OpenTofu, настраиваю сервисы через Ansible и храню конфигурацию в Git.

## Архитектура

```text
OpenTofu → Proxmox VE → виртуальные машины
                        ├── PXE: сетевой загрузчик netboot.xyz
                        ├── Nextcloud Talk: отдельная ВМ для бэкенда звонков
                        └── Monitoring: отдельная ВМ для мониторинга

Ansible → настройка гостевых систем и сервисов
GitHub Actions → проверка Git-истории на секреты через Gitleaks
```

## Пример: сервер сетевой загрузки

1. [OpenTofu](proxmox/pxe.tf) клонирует шаблон Proxmox в отдельную ВМ. Через cloud-init виртуальная машина получает сетевые настройки по DHCP и публичный SSH-ключ.
2. [Ansible](ansible/pxe-setup.yml) устанавливает Docker, записывает конфигурацию Docker Compose и запускает `netboot.xyz`. Контейнер предоставляет загрузочные файлы по TFTP и HTTP.

OpenTofu отвечает за параметры ВМ, Ansible — за софт внутри неё. Например, объём памяти можно изменить в OpenTofu, а параметры контейнера — в плейбуке, не пересоздавая ВМ. Чтобы клиенты загружались по сети, DHCP или ProxyDHCP должен указывать им загрузочный сервер и файл. Этот плейбук DHCP не настраивает.

## Что посмотреть в репозитории

| Компонент | Где смотреть |
| --- | --- |
| Виртуальные машины Proxmox | [`proxmox/`](proxmox/): PXE, Nextcloud Talk и мониторинг |
| Настройка сервисов | [`ansible/`](ansible/): плейбуки Ansible |
| Проверка секретов | [Gitleaks в GitHub Actions](https://github.com/Bitfinch/STONE/pull/1) |
| Дашборд Nextcloud Talk | [Документация в ветке `feature/monitoring`](https://github.com/Bitfinch/STONE/blob/feature/monitoring/docs/grafana/nextcloud-talk.md): доступность бэкенда, доступность TURN по TCP, срок действия TLS-сертификата и нагрузка ВМ |

Публичная версия репозитория показывает, как устроен стенд. Для развёртывания нужны свой узел Proxmox с шаблоном ВМ, локальные переменные и inventory Ansible. Файлы состояния OpenTofu, локальные настройки и ключи исключены из Git через [`.gitignore`](.gitignore).

