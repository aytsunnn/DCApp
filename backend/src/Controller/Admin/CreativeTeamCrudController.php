<?php

namespace App\Controller\Admin;

use App\Entity\CreativeTeam;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;
use EasyCorp\Bundle\EasyAdminBundle\Field\UrlField;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;

class CreativeTeamCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return CreativeTeam::class;
    }

    public function configureCrud(Crud $crud): Crud
    {
        return $crud
            ->setEntityLabelInSingular('Творческий коллектив')
            ->setEntityLabelInPlural('Творческие коллективы')
            ->setPageTitle('index', 'Список творческих коллективов')
            ->setPageTitle('new', 'Добавить коллектив')
            ->setPageTitle('edit', 'Редактировать коллектив')
            ->setSearchFields(['name', 'director'])
            ->setDefaultSort(['name' => 'ASC']);
    }

    public function configureFields(string $pageName): iterable
    {
        return [
            TextField::new('name', 'Название коллектива')->setRequired(true),
            TextField::new('director', 'Руководитель'),
            TextField::new('timetable', 'Расписание занятий'),
            TextField::new('phone', 'Телефон'),
            TextField::new('email', 'Email'),

            TextareaField::new('description', 'Описание')
                ->hideOnIndex()
                ->setMaxLength(300),

            UrlField::new('linkVK', 'Ссылка на ВКонтакте')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://vk.com/...']),

            UrlField::new('linkRutube', 'Ссылка на RuTube')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://rutube.ru/...']),
        ];
    }
}