Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638225;
	b=jAOJBW0uglwy6gHFpp8LAqZmZUsgVHfAluOBXUcVLUBrp2J5zbDusLc3vh/G1GZ+Jnuj
	 rQg77VMMO6gqCZ95RtRXGmSqWqb3tlicv4lFWjYkGaJmREp85SDBuIFJ/y7RGwTtzOj8m
	 WB5AzKoHebXrFB15pdMzdcw4XVsyoiKaNblSeQ1vxra9H8fJf/DFJPPRa48H08ixVuI7f
	 CmyVUl5bJOloIub7GR9V94K/l4BCmTJnfZ0Jw8oqDMz6dY1Y6puJ1++MhyeKhiH9VSIxy
	 LzzOaXhWt6Hj5aWC/7PWVqEMgiJRHFDOE2Bzl4XXOf6eeCOno1ZkYyn0AuCS4eoVReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=lHboKnB3dLywoTA5au/lw+Dd2Z+Y7G8FamH5Q089C4wuTQxRdJ2oehl2Db7lEa9PK478
	 N7FZKRaWMEYKLw4LBBtM8wdqid/XK/oNNywXITT+AIDEu5A2dN0/gW45UJogTtRIXrRRx
	 3Ocf4N5SqFAhtCdNN/Pn4cyYOsnZKeCDFjjou/bxaXh6bavmRet3hQy6GIkggTV1rcj4o
	 PXtTokWS21uZTNHvNAW/NX+jr0nVx0TYJwa7oYvpW8dhjUoKKhsXsx4rpi3/dQJbhHkyH
	 WGYlhIl8Iux4BoccijaCmebdiZdeZTn6WMzWGBYz5vHrPJEr2zObQevVzeWJceHVPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EMQziQb2;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62444606A32F
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62444606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EMQziQb2
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18865ad.1
        for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=EMQziQb2+pmo8o769WURvrAvhBvSoZ/8AxaXZEArG8JTQ3QekTCefn2T0cF2AkMbgW
         64A2CF3xA0e7oi8O7cfEVIWvfK0S+hKIj73/GGdgHZKL0Hed5ymFk57F5+YEbDGvTuAf
         47x9ntBiKoA6SWq8r1hLLdYR9peXh2w+oYR/vzu6RlpOTDPT21tlFM7AksX7gkeAZOBY
         yxZIv2uYOQJJ80nIolWIOrNJg2Pt45RU9XZiintYJyqjOXfsqQ8wG2tDfCU+AaBLtFvh
         /wtp2Vly0WSt/6AOmloFlvQM93R2qzZPGWia2deLDfVqXCeDwQTTNsLP5l3rcDAcrjqr
         KKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=TcD/ZmV8m4k0VnIQRjO8vTxvPNx51urbfp9a7EXfc0pGKzrx8uQkTjhUkuoxuPHbWm
         VslYdj2kdIuPTqhxvJNyKNxCYtHgRqrk36AppexrCtJ47IGDm0+AtB5TR0KEvBQLd5Cc
         1ILQzpZLJpVLOAEVGx+hrlJwpVYuszYrL/EpRr3v8h48aaCSPyTTTI6Uyq+4DIFlJUOE
         i1rUca21KjwCXWlU64H/43FKzuazMvJraz+U+wvDGQIHRi5UaG9xb6im7VPygvKkMpw1
         mwcXxq8hI/YrEfRX+m/nYOwhDHe5uacnesVSM1wmmphzOgSnJPF1kgioyez2BMiXqRJz
         cC0w==
X-Forwarded-Encrypted: i=1; AL+hErFJvGXXOok3BTtxa3Odg6F04Bjt14Qjccc6HhqJvkQoALdMPB1EUFwgJLP3upDixq5EHZm0wsUknaY5@lists.linux.dev
X-Gm-Message-State: AB4q+uG0yfTEkY+XaNMW4OXxMLAm1mmBShbaCEiklgzXVH2zttxiE+ux
	EwL11N5ROqlM04TqiwWDQOqHaS/5AlgwM693oHV1Sq75t0u5jATJA51Rm5QQjHC6sA==
X-Gm-Gg: AZFdTZdq6dmt/4AVkCThxle3HSj2t/TPRzKEVRKutOcpHIsfUItqDs2o6t/RmaqqF4c
	777HZtjCQIeEZ9nSDSpMyQEKqqnVy+2xni+QFUubG3GMet7fwm88g+K4mIEYIqQAKbRwg3Rltzv
	IeanSUDjnubTWyTHt+N23kbKWO7hZQIX7PuILQqdL5iiz/wN02jic73e1twF75epJcsUxOwupgt
	MiWufOxnx9eC1KeukM1smNHTPagvAsBKXOpofpOyUVSX6o98CA+l2Y8akhF5mOJiR6gBsvkd/AV
	GiB0bWFejfz/VAAwZezy1Hy58Vc8c8Z1+bW+eEVYW8c9EVTNWbwKlDXRyomp55j9MRM6/0Vbm8Z
	ArBttXaknt48Uay2HnH9g3sVOz5WyDYCqy/VJhAYsLxgTcAg8q08d4UI74fFVjLYZi0SLyvbGp2
	CL51SjnEJPIf4Zow6GSgg56q/X994VTX/8F8MtrWdgPsAonAbHlbh8BqB/nIvNaKTvLIF1n9M26
	qDGhCSLWVCmnWx9BLYdgGTaL2XOQkvUebwcni0pqeSMKqnuLlGAPHPDVnX05Zg1CRtZgDDHpGAC
	4rEPcv9fMc4q1TAproN8sdUVgvS8badIANuP8+WdC4Bf9x1BMrl8MUUw40tcu7bE4CxELjxgmvg
	4Y/NY+vQLGl65spsNHjUIxpTByb0xtXq+
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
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
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
