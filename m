Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553298;
	b=dYdwnZ6DN5sSvFWdSmdP6kM7lLoa4PWCsqvrW2096sk9X5DirSHrpgI3JFtfmJfGHjRV
	 2ZcN9pK+kn9k/YAnjp5FTmzjjBdvAm186zVtBaoUDVe6Ev0kg3JuvCp91ylIm6pFW8UWz
	 YW4qYoyjnq2cL4mjkw5LTaCKy+FaOZEc8dxe4jCcDsTDs5qnGYkb0YLrKyP2+vjCGuGt6
	 VWnJi+ApIgZbfXxwL2MA/VuEbKC69r58pu4/sWHBiKU0UWWEqEoEEVvXY/3ycgIOJ85bm
	 YWFHCIDu3GiSd89t8DndEf5+vFOalOrrKNYGZU6McBg1y8iyY8XsyQE9RzDLqBSmH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=mlPhMask9a/udYPvJF7+iQZPIpEepuaNKapZ2uBm9KFz4M5YRG58h/0LKu7NrxeJjsMS
	 NfnJrs4JnKhlhe2kteYP53NU8TjuoTjHLPfuJZd/xZDTOzMGhytE6NHFTkXkFCnKSv316
	 8qJ5YRXvN8CwKACgHUGzsmjUDXYJGtsLJfco7p5ubQ9f+CRHQct+4n/rB+Dk+du4x5cq0
	 yW/HIu9//nP8MMes6Ug1Q2Pz5F5CbUrTNSHKiL2Dy63ZTU5DUSAC69f49MPaQNKAq7vr+
	 mpkCmT+7ngIi+MTSRFoAeGTJpbV9YAo8L+Ob22Y5vWNEID8sBZ720oaHCfhY57D2x3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtTbzpat;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76226606A32D
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76226606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtTbzpat
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so24505ad.1
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=WtTbzpatoDyYyIsnJ3N8G3+b6n8TWgONBqkEMW/pVw6O5D4g+mRDHNwtxVmLIAjLYf
         uzx5eRmYfW9Gy/Aq0ziAbrBW5A998bi8/B7r8FQVsHbXWqk3BdQj9onh8gUZesu4BwjG
         8G0IlTPcF84Sfcx4UDdmQ6znZprbttfDw/PDKGRPyDrsVGk50Iwblioq0PxDqohitkwO
         ErikTMUF9uzlkaPIbrvY5mTIe0TKp4TVkW1n6UPHPoootYxgJp8eECMFEv+iUed6v5Kg
         Jotozee8qXFejgngTiEqtI1rsK4Mf8WDPlSAJqv8aOf4O9Wy/V3QGU3td30k7WcJXMzp
         uXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=CS3KEJclr7xEbs3TcH55J4883SxLYLzBMY8YkmH4vw9di0t+HBq4EX+ADKHMWQ+ZI2
         lubInigsszoZg0yKckVu6fmuNQ+LlvGZoeRxlzt/e/S+NNDV1/X4LOTWYUaaUJJQ0rSs
         5B/VJePoSvDTCDMtemNMgW6PRaPvPRLrqjAuqfEkyZYowd6pVlxAEhpenfh2oaeDnIbk
         18JDBEbZhGFCWmL6Sk1yigPoap6VW1i9JALdwDaxYs0SkVSyuCzaxI7ORtB1GEs7SuH9
         8Uq8P7p00j6aeRpk3/lIhAmYAMyky2KqSY8sX7qolDzG7T3GuwAyINBGLfCc2n6C1ac3
         jbJg==
X-Forwarded-Encrypted: i=1; AL+hErGXF4hgoRC3KLkrFRBgytUVucaFNs4F4HI2VJX5x8O/dGmeMtD6U0siQ0/b4RpN7lVZ2tzgsvidsS4R@lists.linux.dev
X-Gm-Message-State: AB4q+uGPw/uVgwQjtLPPhEGEdKVXZm7THZgWf99batOCs6yMMxYZnmf5
	m55tgRUwbPeUFs/TjyKqnFy0jr9oXk1QzsBbA+JuPUiXusRjP/q9K3PBVBWvm2DbHA==
X-Gm-Gg: AZFdTZejYcJV3BQP37Kfbc2d27HJ5p3H64i5Bw6mGkl1s59wgJ+kLaYkej+pJ9xdpex
	Z2IDx93i97NkAEmRaHT8BmZrFjfNgb3U8cDC3Pr7VJOvFGk5ZwL3QysU4QMgjwgcHGwK6520/3/
	gEwCFJRz+SoZc369RBsL2QfjD984/0NKeNTlLiD3HeuqcEXqf5hdIa3vSplyZ0W814mB2l7Ras+
	u7Jg2hk2ePxh6WcomIfFTXi31lnmv8Fwi6eNU0r9/h0Fj0M8ic/eOE3pHRFfip4aYPDVlr/+fIl
	ML3yW4SHs9+LHeSuCaW8/oe04LBudfp8A+L639nU1ONXhojlZNyTmW9ufVxEZk6irSRxLRUSnJ1
	5PT+GlUsg7T6NXbLSM5lySp+4lqu5cU3fHnHHriBDLqWaQOz87qGOAVAMc+Eh7kFzpWG+2/IC3h
	QnU8qqJ+W1VRwF84cVMQxUUPUOFbRSYMbGpKlThj6Lx9YhgL7YRVaItijqV6oP/juT7Q2dUHf0q
	HQjYNq+wC9PmOwFGV5E2NE3biXzHE3Cg17OUUWcfC16bCn/gCAMS+IYsL6wh0Y81LbYb4GSXpdA
	xgMoB1rIEH0zYAbcE5B1mP/o0S2LlyptdzM/f984QRHvUTPCyyUl6C5IL9bEjfDNsbyQi9aZ2Zc
	86Yifd5zI8mTk
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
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
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

