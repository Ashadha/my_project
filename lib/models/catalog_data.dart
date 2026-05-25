import 'product.dart';

/// Static catalog aligned with Stitch HTML image URLs and copy.
abstract final class CatalogData {
  static const List<Map<String, String>> categories = [
    {'icon': 'devices', 'label': 'Electronics'},
    {'icon': 'apparel', 'label': 'Fashion'},
    {'icon': 'chair', 'label': 'Home'},
    {'icon': 'diamond', 'label': 'Jewelry'},
    {'icon': 'auto_awesome', 'label': 'Beauty'},
    {'icon': 'watch', 'label': 'Luxury'},
  ];

  static final List<Product> featured = [
    Product(
      id: 'sonic',
      name: 'Sonic Clarity Pro',
      subtitle: 'Experience the depth of night in every beat.',
      price: 0,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCBhCuwupTHEI_v1ToCRj2nasq_9AFVKt9kWew17xh6MJ1WtQlOhzL5Qf-IoPw8nWVFkO6HIncsRTIHE7WaUy1B42tB9b5hLiLBKKtFivcXmMyXTOdkryDJk5a0-Y2G5_IIZPkzxbh0aozMA98txgLdCoccfrYRJc6EZ3CYXRZ_kNUmVQPWu7CnB2-s_Q4NDFZNrx0dCxsnVRH8hrGrYrncLK4LpCLUs8llna76Q5BcmJ2LG2GvG8T85_M55ewaKJEMsRBFMdBUb74',
      badge: 'New Arrival',
    ),
    Product(
      id: 'midnight',
      name: 'Midnight Horizon',
      subtitle: 'Time is an art piece you wear.',
      price: 0,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDiohew24prTD0cQfFzly0vFzhQze5Vt1m5IucY4E-7QnMki7Dds8ua58AfSkS2XwjVQyxZgyYbVVTLTHwH7ne-5sNZ31h69GFsgqo6iiJBv5q5LTsqtjYfJvufWCQE-uZQNFOloUdws5oSc5HvG_TtJK4y8jqKAqF5ftFHZslobYITsCMyRWxDN7yRkZ36TP61zDkXXQkpF3BMGMIdrBK9E0Vs_jfNsuR1osfF64vvGJHzeQ9Jy-dyOC5zR7uUPr_7_gsdIcj-Fwo',
      badge: 'Exclusive Edition',
      badgeIsTertiary: false,
    ),
  ];

  static final List<Product> homeRecommended = [
    Product(
      id: 'eclipse',
      name: 'Eclipse Frames',
      subtitle: 'Luxury Eyewear',
      price: 280,
      rating: 4.9,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDlbAaWbqcuPNF_ysm5gA3ws8Rg7BnwbSkVs5pfKFvBsOCGw5PNxaZbESvXBkh9-qTSja28I1ry8Du4pyJBdQRYPb7LVZGa92sGzj1d2Rw5G20siSU2KNLAvWKcbI-HdtmNkSuNDmt91I6H-tfjkN1hXq1LLgXHmKgrkTHaS6X3CORY-yKgTKrn1aza3P57iesptwAVsvFrU8IYOPaHcYARGJO6laKndepegl_ERjNnOwNH4qSFRCDtIMQbYOWUoXVjywlHobm9WDo',
    ),
    Product(
      id: 'crimson',
      name: 'Crimson Velocity',
      subtitle: 'Performance Wear',
      price: 145,
      rating: 4.7,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCdd7rywzl-AtECtaIIGrLGZE4IwVfzZuXBN88KxyOKBDt_hNKamvLCMixuuLsGU6F5jatS5lRuvua19EPw1009OEJEfSR1Rpg6TjTN1fL8L8UhnTVBrnav9AcJmWx4zcvi8DaBcMQJlQ4kasqPksr4vv1nTUIXN1ro2EMdf2Mz4uQm3GZ3Wc-fjliVgWgFQBhGHFr5W_1Y0YQRE1J4mlPkxGW5cj9eqESq-dy-tPKWUivp1Fw86mvvOQ6YWer7uP_8J0aTdlvQKW4',
    ),
    Product(
      id: 'noir',
      name: 'Noir Capture X',
      subtitle: 'Tech Retro',
      price: 1200,
      rating: 5.0,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD1hGMTs5-Isl74L1vwQaxOcOEFGxUHQP20qQsU2IquXofoBlllLatkOv1UrJCO9JvcdCHjTg97DLYlnYZzo6ZoNk9req54UowW6j-MT_UXcr0CIoBGj0gKLixJWfAuLmFmvX3fKhePsk-pHMEITguhYVrJ7VJanxPFEKgCEohHnw8UjB7eaFw1cNyk_CLmyFUf8knn20t9icLuOhoVXHk4_9xa0yQk0UmGueoq8x4p8YB5eH-IUwTQ2iA4l6m0ZPw_p-L_cp90eXs',
    ),
    Product(
      id: 'essence',
      name: 'Night Essence',
      subtitle: 'Scents & Rituals',
      price: 85,
      rating: 4.8,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBSc38Puvt7f1F5V7ONrXOLm6OTXc4L7Kqg_qeAbSBxmxTotinEt2VMn3tR-VOmsKMeOuiB3cSqW9r3dEA1xbQSitgAxeTC33j8-4D0cXCmdW8SRxcWpYeCt-WBLUBwUN8vpy12_HIxGpFkr37Rfs_4GnaAib0ywJ5HZcNmAEFbe5yxH8rciyOnRkYtMRHgWBtNiQdWCQlxszRNfe835YRKn8FsI76_F4ik36PoIF6WXYFlvMSDDvsKIP1OcdspM2kBQIv6txEcpVw',
    ),
  ];

  static final List<Product> listingProducts = [
    Product(
      id: 'satchel',
      name: 'Obsidian Satchel',
      subtitle: 'Midnight Matte Collection',
      price: 249,
      rating: 4.9,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD9SZCnSsZWALo9jcFSMTv4lQQosGOUxvlc3ZXZEGqWNluHQqONSrDdfZVODtazXR624NMvxoWilhe3axqgdzBZCFJ74Xrx5x419YowfO8lYLn7bplaK7V1Ri4HmITwcqc9EPUQ0jWqGAyofZDFxvXBK217IWuhDrsfsVto9p674CCm8iOWaftcBPweVmFConbCIDScsIlqcfjLtNuu6-SPaDh2t7moXAsjb2Y1dO4MZQnUxx0BsMxCpWWf5aFCLbyDkWojrJr0jaM',
    ),
    Product(
      id: 'aura',
      name: 'Aura Timepiece',
      subtitle: 'Limited Series V2',
      price: 395,
      rating: 5.0,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAXRhow_TljrlyIQF4qkoytqScn_Byz9Bx2Z9_3wZMKJakOWElDGBkjnBvkGRihbHrh6xYKbzVX1P3JOoqdVjSNXZmJiORLx5ok50hS1QkOkfOVDZWHmIXJSmM5oPoZ-wct_M-KuFj0e9XTOXKzdkxoaby4At3MbEAaPaGpP4Chnxk6pyGnPGZI-nFKA37Hx0Eup5Go_dy2XDSe12YjJ2keZB1-VHeBQPG6lR0avdWXkH6uF5kZxIdkRWnDl3_jVz2jxud1SnDZDcY',
    ),
    Product(
      id: 'kinetic',
      name: 'Crimson Kinetic',
      subtitle: 'Performance Apparel',
      price: 180,
      rating: 4.8,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAi-qEAz68MXWv-GsoZ5_xySBukTJ-O56N6D3qv0WXO0PtmCv1uGk4zurkTlZIAo05lPfP9LppfTq_Y7URJJNLdEoVgOOqERNB4S56H8QUFcOpUm_VhtnneSZRBbwdE9gISn01ETnJDYFREj_s359gesODeXpUbWLb-B_zAtBLqpALjM11IDBCtWbKeUj16m3UsuqP2f8Sb_shhVgV5kuUzu9zJlFzx_k40XavLQUecflHWWI8cL2_BuqxgXe9prJHDZUs4YWdFC0g',
    ),
    Product(
      id: 'echo',
      name: 'Echo ANC Pro',
      subtitle: 'Acoustics Collection',
      price: 299,
      rating: 4.7,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDpre5o9In7NCpF9NuTCRGdROED8qoA4PglK-J-EqiiB3n1FUjU0BLtRiavdRBiTo_PKmYs55sbiHfmfgBv3ys1NiZIFbPnCXTCMs5SVEUgIvjceyliJ-EPJRlKm4CpGInT8JO5aPdtNtBIGK-hcJMQCvhg-CN6IK87fmoFFfIr6ygWI6Tbgooob0iuvgWI6D-hDUNGDKBa_836y8d8QbKU5lwU8AVtej7XytjP3ADIti6iWowb2MdhcTCOos9QoK0EUAFdArrnQcM',
    ),
  ];

  /// Detail screen hero product (watch).
  static final Product detailHero = Product(
    id: 'nocturne',
    name: 'Nocturne Shadow\nObsidian Chrono',
    subtitle: 'Hand-crafted in the heart of the shadow district…',
    price: 1299,
    compareAtPrice: 1550,
    rating: 4.9,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAn6yjWL0VYTIsxEs62r8VZX5lqejFtUaN5RyW9I-ttYnAlLu0aX313W9cIje04gLv17AJRJ0APZbQn_I_OYH8yW7wu10rCO3JZnbr6IFnHzOL85co8tAyhRSaFXpuvXxl4YgUcp_Yk46AaZNs0_mif5o8Z5TakEfrBbjep3XzTYDvK-A701UuVf_s3DAuQGzuF-HgW66HXXzSVoig3zNazaNmlkcEuGLjL6oeaXC3KPnnPNKJVicPE7sgAHD8YIiL00VWg5t-20jI',
    badge: 'Featured',
  );

  static final List<Product> detailCarouselExtras = [
    Product(
      id: 'img2',
      name: 'Alt view',
      subtitle: '',
      price: 0,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDJDUwMbk_HBb9z9NWXXoi1hjDu1jOV7uDZru6RQZMuvk9MFTaR1f7TYyFpZ2dwKVBFZt2gwTiHB2dwIhZ9NifEZtqmjOEVsvl3V8sUOlcFjWRuUxNUttYuxT9exiBHo08RUYw_fG6cGOv1fEgfJuvSv3XwP1AVnoox7nPkyCeIKVPEPOkbCUErg-VPeoSbURYvg1SWPxJ23gcpQzOFF3TBhWfrdz_EbBi-h9Jr9PuRWvWSFSz6p6QInH3SJWGkGRCv25A_MlfoF_4',
    ),
  ];

  static final List<Product> completeTheSet = [
    Product(
      id: 'strap',
      name: 'Shadow Leather Strap',
      subtitle: '',
      price: 149,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuArmhxooMfED81uu6oMwpxpiYR1oUpDzUOl_vAA1ek3CrjtJrB0hYxWNtyfDuvyJTvAxfFNTXTULMc6Ps99LCdcv2x_WsZpiZLsSYYkV6_BWqcoR1saPqx1nf4TRS_h6T8i22jSSpFDECpSmaqYD3EHSeLSG17KvJ-ugcQ8OnOtYbU96HwVDs2xGdq9p1G0ZX5EtRaIusmATJ6hyw5UNybQOq-BRiWv9z-JbfnXt2QH_-o7FqkUjcPdnYjMvrgqiPDktWqd1ToW1dQ',
    ),
    Product(
      id: 'care',
      name: 'Obsidian Care Kit',
      subtitle: '',
      price: 59,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBTOfToSwgkzocA--rj6IQ0f-nhc-7yCLZl19_iSdqdcgmXaNvzu8Ylel6wS8uo4rY4AM6BF4kztavlEyKXrbVnLAHUM_Wct6kgYgjmBytTVxNe7-Z5stjYaRRVykoBSa1uMaGrtpPcvvEFC1k9sMyHzlSPmb6jQF_9fg1axa_HeoXKiS4mcV5LALYHqVOlNTRmDgLHV35Dn4dcx77G2VYyS-Het44GDTLmK82UTpLu_bxvm1uYs9z0e66y05qckNqE4bxFvcIxkBQ',
    ),
    Product(
      id: 'dock',
      name: 'Neon Dock Charge',
      subtitle: '',
      price: 89,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCKR_PmLHrxXyUYpXdgTiY7wQhvKISQ2wvsYj8ZHshpDJOmz4OBVFNEH1t-uAbqsd47mvpWN1o7ZO9BIWfKcXosN4wbCtw4AEGmygADM-YWDLCCqLTW0BdqAm22LXbN24RPefJaYYykMTLXWZVmJ60SOEY1T2l4NRFrocZbLuhZeu5QJD8wnL4WZqoQIfSFCFJpwlykP9Lj0Ord7ZKAilXr_od2ZLXwG_aF9C14w0viU0p79-MlQnW6D0S9FCAhHjh8BSS4BovbVok',
    ),
  ];

  static final List<Product> cartSeed = [
    Product(
      id: 'cart1',
      name: 'Midnight Orchid Essence',
      subtitle: 'Limited Edition No. 42',
      price: 85,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBMjpVR9W8QlftCqp7TlySWqYGFnPMsdQ110nMxHdMoe6xtHak79fSDd2CK98jI1NG0mHUIEPg86uBqVB5Oyyo9ibmaPU8pb0grUM5zQmLnvxIEyY6QGpiwj4vOayN2zYtZ8yPTXc0WgLcUwlvyOqCi8pXZOlRPu-kHEXZnlE_CcasKTpLZlTl_vkb5dSPEmhbtiPelzdhdKGe-kiF7VSP4rrrvKbphudax6On9LyCnq_C_QcNkDrD1mQIsNDcP7JNlmga2hoVS6Kw',
    ),
    Product(
      id: 'cart2',
      name: 'Lunar Chrono Watch',
      subtitle: 'Obsidian / Neon Pulse',
      price: 299,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAU8CWizshLhJDnfhhHCvuRLkVna51-fClcSTmI_5KxIxsAbj6GGJ6usArgMrGQWAhNEW3rPgdO-4i3PlcNXcojJif-s_51_1uMF8WPPAqFTOT0bPVqXYUSfbEgxE-26Q-Iaa4BdulVudaCy9BiDuPfrm2OfmHZZz9FHhLCBhX7VRdzyDEGxJTwwvdrsUJPP2lg8Qbe3iLZvV08Xth6UlLuhl74vKhKi9ZfCFPae2ERhMYZoJPlFY_Pi9oJFGgU6C9SAIQ0ZB4jPsc',
    ),
    Product(
      id: 'cart3',
      name: 'Nebula Skin Serum',
      subtitle: '30ml Botanical Infusion',
      price: 120,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCXXebwEaFMwe-ceR2l_GspiT8iNweSIJr8EE4PCXHj9zziS1rZ2yl2CjmmZGvPtCbhJowWJgIrhwjxip_ad_gaSLJjCyOQo09HQe_AuAEEyYfbnsk-aRalJOCVO79BrflgLGQY5DnFbIdb4b3nwTvzuG49f-48vWwT3MMtcqC_BXVFHnY8XDgBO-tpaHhcYDF5kFT1RaLqBCiEOxW7ASayaaYT9SWg6Rv4-xUZ1pbl8NUK7dz22m7fEEHk6xt7vD06dZ4Ab2rSS9s',
    ),
  ];

  static final List<Product> checkoutItems = [
    Product(
      id: 'co1',
      name: 'Obsidian Prime Sneakers',
      subtitle: 'Size: 42 | Black',
      price: 2999,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDboAnPQQb8ySheG7iYeTf0dVa4PWpxGb5sEW8uM47n9A-hs7Km6h9kjxZ3uJZWmGkpNGGWAGyxo-Om3vwsh5RdMmOv9-Zh6DfIsN-8Dl0_uWHO6a0p8d6H7WVpTAroqUeU_mFkCQSpvdX_iCf4JlK_wfVFDz6e6HMD3HiVaNqzUhK0KfOKZgDisXM7Xco357Q4A7TS0J2Z4bbdHszgCN5Lyynfh7VJl3GY5dz7ZtiKijAYaei7JEnwFKAdSp9hiQYh0Ldi4X2aR6o',
    ),
    Product(
      id: 'co2',
      name: 'Neon Chrono Watch',
      subtitle: 'Limited Edition',
      price: 1699,
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBYB03590GzyArkqzp_EKV3_ffvkVXcQH4Ubh6XTmQyzTDoFU8UuyQ6MvnaPV-nC0Mmw7_rd7-pA5_NLlrS5uY0LYqlRTucRconk3nvtJERNqK2ojx3Lg-cE6W_XjS4OphYDQqDdCXd8HtyRoa6V3kTiwvOJtEBnYj1vLdtkv43tV_AIVh26g8r_msgr2ZTwTgvFZdoPwbrhNXw-gMOAMGG-wGc4hXtfAy82Ekr6_JJ2fJiw8d58K_VMnfNnz8FzixYE65VPjuMSVk',
    ),
  ];
}
