<?php

namespace App\Entity;

use App\Repository\EventRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: EventRepository::class)]
class Event
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    #[ORM\Column]
    private string $name;

    #[ORM\Column(type: 'datetime')]
    private \DateTimeInterface $dateOfEvent;

    #[ORM\Column(type: 'text')]
    private string $description;

    #[ORM\Column(type: 'text', nullable: true)]
    private ?string $program = null;

    #[ORM\Column]
    private string $ticketLink;

    #[ORM\Column(nullable: true)]
    private ?string $linkVK = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkRutube = null;

//    #[ORM\ManyToOne(targetEntity: Branch::class, inversedBy: 'events')]
//    #[ORM\JoinColumn(nullable: false)]
//    private Branch $branch;
//
//    #[ORM\ManyToOne(targetEntity: CreativeTeam::class, inversedBy: 'events')]
//    private ?CreativeTeam $creativeTeam = null;
//
//    #[ORM\ManyToOne(targetEntity: Category::class)]
//    #[ORM\JoinColumn(nullable: false)]
//    private Category $category;
//
//    #[ORM\OneToMany(mappedBy: 'event', targetEntity: Media::class, cascade: ['persist', 'remove'])]
//    private Collection $media;

}
