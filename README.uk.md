# Hyper-V → Azure - повний корпоративний плейбук міграції

**Мови:** [English](README.md) · [Українська](README.uk.md)

> Корпоративний плейбук міграції від [Boryslav Deputat](https://github.com/boryslavdeputat) - Cloud / SRE / Platform.  
> Зроблено з **KLAV (UA AI) / КЛАВ (УКР ШІ)**.  
> Сайти: [Portfolio](https://boryslavdeputat.com/) · [ClawDBot](https://clawdbot.llc/) · [AI hub](https://boryslavdeputat.github.io/boryslavdeputat/)

**Сестринський плейбук:** [Hyper-V to AWS](https://github.com/boryslavdeputat/hyperv-to-aws-migration-playbook)

**Аудиторія:** керівництво, PMO, системні адміністратори, DevOps/SRE, мережеві інженери.

Повний **програмний комплект** переносу **on-prem Hyper-V → Azure**: ролі, AD/DC, мережа, агенти міграції, cutover, вартість.


## Оновлення 2027

Аплаєнс Azure Migrate робить Hyper-V найріднішим виходом: 30 днів даних дискавері керують райтсайзингом, Hybrid Benefit моделюється по кожному ворклоаду, а лендінг зона CAF потребує AI підписки, GPU квоти і приватних ендпоінтів моделей уже з Wave 0. Деталі: [docs/2027-update.md](docs/2027-update.md).

## Коротко для менеджменту

1. Discovery усієї інфраструктури та залежностей.  
2. Landing zone у Azure.  
3. Гібридна мережа (ExpressRoute/VPN).  
4. Стратегія **Domain Controllers / AD**.  
5. Реплікація через **Azure Migrate (server migration) + Azure Site Recovery patterns where needed**.  
6. Хвилі (waves) + freeze + rollback.  
7. Decommission on-prem після hypercare.

## Карта ролей

| Роль | Документ |
|------|----------|
| Керівництво | `docs/00_EXECUTIVE_OVERVIEW.md` |
| Sysadmin | `docs/07_SYSADMIN_RUNBOOK.md`, `docs/05_ACTIVE_DIRECTORY_DC.md` |
| DevOps | `docs/08_DEVOPS_RUNBOOK.md` |
| Network | `docs/04_NETWORK_TUNNELS.md`, `docs/09_NETWORK_ENGINEER_RUNBOOK.md` |
| Контакти Azure | `docs/01_RACI_CONTACTS.md` |

Технічна глибина англійською в `docs/` (однакові файли для всієї команди). Український README - навігація і summary; за потреби дублюйте ключові CAB-шаблони з `templates/`.

## Відмова від відповідальності

Освітній і операційний матеріал. Перевіряйте compliance, контракти і SLO. Суми вартості - **орієнтовні** - беріть AWS/Azure Pricing Calculator і ваші EDP / EA ставки.

## Автор

**Boryslav Deputat** - Austin, TX · info@boryslavdeputat.com · https://boryslavdeputat.com/

## Ліцензія

MIT - див. [LICENSE](LICENSE).
