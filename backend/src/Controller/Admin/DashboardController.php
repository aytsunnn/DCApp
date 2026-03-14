<?php

namespace App\Controller\Admin;

use App\Entity\Branch;
use App\Entity\CreativeTeam;
use App\Entity\Event;
use App\Entity\Review;
use EasyCorp\Bundle\EasyAdminBundle\Config\Dashboard;
use EasyCorp\Bundle\EasyAdminBundle\Config\MenuItem;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractDashboardController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class DashboardController extends AbstractDashboardController
{
    #[Route('/admin', name: 'admin')]
    public function index(): Response
    {
        return $this->render('admin/dashboard.html.twig');
    }

    public function configureDashboard(): Dashboard
    {
        return Dashboard::new()
            ->setTitle('КДЦ — Админ-панель')
            ->setFaviconPath('favicon.ico') // можно потом добавить свой favicon
            ->renderContentMaximized(); // делает контент на всю ширину
    }

    public function configureMenuItems(): iterable
    {
        yield MenuItem::linkToDashboard('Главная', 'fa fa-home');

        yield MenuItem::section('Контент');
        yield MenuItem::linkToCrud('Филиалы', 'fas fa-building', Branch::class);
        yield MenuItem::linkToCrud('Творческие коллективы', 'fas fa-users', CreativeTeam::class);
        yield MenuItem::linkToCrud('Мероприятия', 'fa fa-event', Event::class);
        yield MenuItem::linkToCrud('Отзывы', 'fas fa-review', Review::class);
        // Здесь будем добавлять остальные сущности позже
        // yield MenuItem::linkToCrud('Творческие коллективы', 'fas fa-users', CreativeGroup::class);
        // yield MenuItem::linkToCrud('Мероприятия', 'fas fa-calendar-alt', Event::class);
    }
}