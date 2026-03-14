<?php

namespace App\Controller\Admin;

use App\Entity\Event;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\DateField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextEditorField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;

class EventCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Event::class;
    }

    public function configureCrud(Crud $crud): Crud
    {
        return $crud
            ->setEntityLabelInSingular('Мероприятие')
            ->setEntityLabelInPlural('Мероприятия')
            ->setPageTitle('index', 'Список мероприятий')
            ->setPageTitle('new', 'Добавить мероприятие')
            ->setPageTitle('edit', 'Редактировать мероприятие')
            ->setSearchFields('name')
            ->setDefaultSort(['dateOfEvent' => 'DESC']);
    }

    public function configureFields(string $pageName): iterable
    {
        return [
            TextField::new('name', 'Название мероприятия'),
            DateTimeField::new('dateOfEvent', 'Дата и время')
                ->setFormat('dd.MM.yyyy HH:mm'),

            TextareaField::new('description', 'Описание')
                ->hideOnIndex(),

            TextareaField::new('program', 'Программа')
                ->hideOnIndex(),

            UrlField::new('ticketLink', 'Ссылка на билеты')
                ->setFormTypeOption('attr', ['placeholder' => 'https://...']),

            UrlField::new('linkVK', 'Ссылка на ВКонтакте')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://vk.com/...']),

            UrlField::new('linkRutube', 'Ссылка на RuTube')
                ->hideOnIndex()
                ->setFormTypeOption('attr', ['placeholder' => 'https://rutube.ru/...']),
        ];
    }
}
