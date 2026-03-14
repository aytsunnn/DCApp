<?php

namespace App\Controller\Admin;

use App\Entity\Branch;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;
use EasyCorp\Bundle\EasyAdminBundle\Field\UrlField;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;

class BranchCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Branch::class;
    }

    public function configureCrud(Crud $crud): Crud
    {
        return $crud
            ->setEntityLabelInSingular('Филиал')
            ->setEntityLabelInPlural('Филиалы')
            ->setPageTitle('index', 'Список филиалов')
            ->setPageTitle('new', 'Добавить филиал')
            ->setPageTitle('edit', 'Редактировать филиал')
            ->setSearchFields(['name', 'address', 'phone', 'email'])
            ->setDefaultSort(['name' => 'ASC']);
    }

    public function configureFields(string $pageName): iterable
    {
        return [
            TextField::new('name', 'Название филиала')->setRequired(true),
            TextField::new('address', 'Адрес'),
            TextField::new('phone', 'Телефон'),
            TextField::new('email', 'Email'),
            TextField::new('workingTime', 'Время работы'),

            TextareaField::new('description', 'Описание')
                ->hideOnIndex() // скрываем в списке, показываем только в форме
                ->setMaxLength(200),

            TextareaField::new('servicesInvalid', 'Услуги для маломобильных')
                ->hideOnIndex(),

            TextField::new('phoneInvalid', 'Телефон для маломобильных')
                ->hideOnIndex(),

            TextField::new('fileInvalid', 'Файл/ссылка для маломобильных')
                ->hideOnIndex(),

            UrlField::new('linkVK', 'Ссылка на ВКонтакте')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://vk.com/...']),

            UrlField::new('linkRutube', 'Ссылка на RuTube')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://rutube.ru/...']),
        ];
    }
}
