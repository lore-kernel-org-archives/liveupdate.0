Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638807;
	b=ZVp7XWk/Tk/l9LCYajh2IblTxt8JqyDD7rLwlnVuHvZn58JAY9LEFIQtH+qVxH0/AMYZ
	 aoFan3CEdOFW/hGSFaNmjGDBJkcv0fJ73uQrq0JqXVeRYVZsSXjyXjFmIy78gUfRQAPkx
	 wJbRrtKniUgmArPRMyQKtUDFGkJuY0mcfU9Juz188A7DhEymxS7b0QUbzTKVx3bhCFlO4
	 dCXN9ZHN4cBJfXAbKB18BxIbW2Nn9/s3Yizw88YCmgWhQDIlvw3NzjhOpig6fufEua5sk
	 RiKd3s4BN1/klhJWcXl8ecoABCJRZrr5a9kY7VE3Umu6nI9TC48diDv97JxTozt6v7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=mx3OQEyGcHI4nCXg9S62vfGAvfTxc+3zYeihRxGXUc1N77eDKFQgG5qEQilO0Bynsi9q
	 +RyfW0xmer90cZND0SeUFeR3sdJ4nDk/FIBCO7FYqaYdtm5Uf38c5sVWqhi2T3Os8kwzG
	 kvCwSTK6hBKxXNyizSmdCB4xe8sUr/5S55gTXHzio/deLceVkqbV5mGbJv7dhKgCo/KVu
	 eCZLp+gNA5B8gdUdI6GLnG4bYHxglnodVFltQJItFd2cR6RZY9rJXrNbEGFZoXkpsh+wO
	 eM1Emfy086EW3nHAKLEx/ITPlPGBawOC3aCtLnnphSYVdUe5jfdfJhunnee1CLL5Oow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j02qUTzT;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9E2606A331
	for <liveupdate@lists.linux.dev>; Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j02qUTzT
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f048bc09d7so30075ad.0
        for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 16:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638806; x=1798243606; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=j02qUTzTvEvG/TE7MGIDOgNzMeoEtKXE6KT2vy6SxQYtY/LeXV7+CJ+e7dWSVVCNZ6
         azlJtc5HvOx5GsN3OVUga8fOati5Zmxpzk8LRdg9ci1Z/KS4nSvdh0a3uuliYowFk8ei
         r8RSuacQLTKCrmgTqZWgA/KHUGV9mypVFwverMP2vRGO8xDZ1pbz4mZ8X5BoBXpwJx3k
         obK+lrtiL918UhyO4PKlPJI6vHA2iSLvEdINO3A2MjnZ6HHmQO491vOIzP3uQv02B8m6
         v2Amry9SdoE9D1tTXkr5fo7J4MOeT9SClnwxHfru+FQJT2Q8Xl5qPfMR1b/Ypyz1RaTX
         5UcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638806; x=1798243606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=YU12EPU/p2ZG4apFiKc45q/TfPPRosb+3ocWiqlqfFovoNxM9IDusawH8qsoraegi/
         Gqer9Hp1K3oYaSZG/ghjRzjCWld9to2RN5DIComfCIQkHt9bWft8kiOlF4daKiZy7WvO
         CsitZZhWsjcxZ6/DKWRmt4JqoExstuLCBVts+dEr4NnXYIy06ueF6anElGLa5aCqZHiR
         cl4JG2R52QoSS/XxteDOcPl9jG1MUl4srLgg/cZNpjnyC25cB3jkvm52b1NzU9K2Wg4E
         KaxarrhWuBRqlML2Q1An1F2odchCJUUQfdvetJacUfGC/oCaEKhzoCsdR6XFb7lO7vYO
         IIGg==
X-Forwarded-Encrypted: i=1; AL+hErEN6ol3BcV/WDxSCONcqah8U6eO8vF2kCtwGyNzI/roG6q9obvPydqHMsGuIPuTqhI0o3bn0crJGAa2@lists.linux.dev
X-Gm-Message-State: AB4q+uGwo54C8swA6z60oAYDUJ07ug2fk92nddNMr81Dd6aMCPUXHoF3
	DxYPzFeWgiiip+YTdMr/uSlXy2M+imQT2Azf3h1hZT3jCZhNxINv8oasEJW0IZ+PLw==
X-Gm-Gg: AZFdTZf3HkIS9y1rqnwxGhnCDhGBJlw2q+otTv4pOvxDqpQWT+owXovjhI9ofkelkRz
	gfB2LKoNR6muVpy//V7TTzy7vjiJqnnoQdpvyQUx9uR2b6axPZ3s6wI4k8p5vUIn3r1S4RCReG8
	E25T7+Al7maoIL9LHt8haVbXon8clYLWbjUvRs9b2nCv54jArDkwPvTGU2IeOJ5Rt68J2WRKlyi
	U+szijpgXEAT2UgAWMwI2F+qYd4t3DiHjE6mF5EAYfQTXosGuLaRnZt6/ky6etnEL+jD3LcgHRX
	X/b5URQr/duLBnjgP6Ehb+DDyl0uOq20jQrFGNYCdU0nHo3aVU7Lv9BwJJbdUfnU8xkmGilxr0O
	tXR63DuWZXoPsLqQwlGveopkh801UfNDbyParfehSxIVAzdQHEPkwYVfWfUoBb5AP8PbOoJrQCx
	o0bcjat3w7e9AVWRjUXTmYPlOPl562UWNvcp9+AcShUPuoBEwmzCG9/A/ASQsc8V0RT74Ia1u+d
	jmsvNM8PGpMtFDDstzLgFXd9P9L+rUjDgAysyaCOnlLT7Fwf3fRXjb1F1h7dCsKPku7x0zz1zbX
	z/QQGUeTMKH4CibN+opTYmNGJnI1nVgz/hVmF7hs3Lb8Dcrtf12iCtGyqoHaxpAUr91IV5ccm6N
	gSfgE4/9ZrXu3
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
