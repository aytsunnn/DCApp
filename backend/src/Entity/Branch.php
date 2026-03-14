<?php

namespace App\Entity;

use App\Repository\BranchRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: BranchRepository::class)]
class Branch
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

    #[ORM\Column(type: 'text')]
    private string $description;

    #[ORM\Column]
    private string $address;

    #[ORM\Column]
    private string $phone;

    #[ORM\Column]
    private string $email;

    #[ORM\Column]
    private string $workingTime;

    #[ORM\Column(type: 'text', nullable: true)]
    private ?string $servicesInvalid = null;

    #[ORM\Column(nullable: true)]
    private ?string $phoneInvalid = null;

    #[ORM\Column(nullable: true)]
    private ?string $fileInvalid = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkVK = null;

    #[ORM\Column(nullable: true)]
    private ?string $linkRutube = null;

    //    #[ORM\OneToMany(mappedBy: 'branch', targetEntity: Media::class, cascade: ['persist', 'remove'])]
    //    private Collection $media;
    //
    //    #[ORM\OneToMany(mappedBy: 'branch', targetEntity: Event::class)]
    //    private Collection $events;
    //
    //    #[ORM\OneToMany(mappedBy: 'branch', targetEntity: Festival::class)]
    //    private Collection $festivals;
    //
    //    #[ORM\OneToMany(mappedBy: 'branch', targetEntity: CreativeTeam::class)]
    //    private Collection $creativeTeams;
}
