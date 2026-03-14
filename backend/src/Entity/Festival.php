<?php

namespace App\Entity;

use App\Repository\FestivalRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: FestivalRepository::class)]
class Festival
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

//    #[ORM\ManyToOne(targetEntity: Branch::class, inversedBy: 'festivals')]
//    #[ORM\JoinColumn(nullable: false)]
//    private Branch $branch;

    #[ORM\Column(type: 'datetime')]
    private \DateTimeInterface $dateStart;

    #[ORM\Column(type: 'datetime')]
    private \DateTimeInterface $dateFinish;

    #[ORM\Column(type: 'text')]
    private string $description;

    #[ORM\Column(type: 'text', nullable: true)]
    private ?string $program = null;

    #[ORM\Column]
    private string $ticketLink;

//    #[ORM\OneToMany(mappedBy: 'festival', targetEntity: Media::class, cascade: ['persist', 'remove'])]
//    private Collection $media;

    #[ORM\Column(nullable: true)]
    private ?string $linkVK = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkRutube = null;
}
