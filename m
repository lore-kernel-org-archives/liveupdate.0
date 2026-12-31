Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719354;
	b=J1qNmQOOtW9EcYsu6q1VbYqb+dlP9vAW4s4mwW0Udi2d3Kxc/FLLjru+s/lLMMryqGdW
	 DFEi3F/jG2+g/MuWyznP205px84SROoYWJVIrGv+ajL+F5oSt6WMn45kpgdOGDBfR/iCl
	 BtWI64BWs9etXxkN1tUoCVdVA/mtIXZwRvA+/gCUYx9xKecioCh6dCOhUytkY4N9jomyf
	 jjMR7GqZEsq6DTydIxDVkh4b0J9kN2ozZodnIrIiGPEPzpJBQgg4XJk1cIyu4RL+ujFpG
	 AXAfsfyI8Wo0rTVW9jiVLMRS2+JN2GTPHoHL+yuZUKW4/yM2p8OzFSRFF0fiJ9ZkWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
	b=b/Ld92kLjhm6Gy5fQ13/48+pVtyl8ZDS9bvV9SmrRN34OJUiUwblDkC0Yv0qun7to8Kz
	 VsTrtQ2NbqZg6+z7j4HHBlBdMFmh3qxalc4haMgOfWqeHJj5zm8v2oeQNQzfPBF82UtE0
	 q7/9qr0KI9Pt/+Ro4Q7/XjqSpnE6QsAFM3AAdRqfpqkzIX8yF4S5fE6r0Q/tgdmsZE/vf
	 +yOvYn1cM9FNaN3qe3pzeCq+bh4ZiR3ysmqbStHocg9q0esJQN/VRgBbzPFUiRR3emdN0
	 oGAsBYsW2Uwtz55Ox1RXaF2DqNxkvl2AiPfq2zf6GgYcRipGKRGVPn2UNe74FDHsLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZGAgVCE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9302606A31F
	for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 12:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9302606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZGAgVCE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1999005f8f.2
        for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719352; x=1799324152; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=nZGAgVCEtzdK6JA8s12irfkf/0jy1MYo81gzJVl1/YcGkvJCLRbmI6SMnCRLLmYip6
         9xn5rAuoY811t1CJtjHYy6oxVOybxsXb6nXt8Pr4xjqqs8B1HGww5J3E2P2gFAvt2pkd
         YEt8pefQRl6OV2h5H09byfVVEEQCmIZlY84TfmlAHLeUeAIMpVV6FKD4zSSTfFrv3Xem
         ffmnvW/yZ+CNwPY6/Jif6nAtB5TkG9U2ts71liB/yKliLJuHz5bGl7PpTkqqY1X046Sj
         Sa+BbkmKqYOofUC5rYcwaUSupqi8Cc6GOibESDTcyezNq3i/jaBjdcq4+/K8OyHCvwn3
         MpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719352; x=1799324152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=LhfQzskWlHt/CGeJrU4UVdWvnJwgYJMHUY5wWVHCNDSXF3ceAccT1lTX+wrv4MhKe/
         PntL2LEZ9BuHUMiro3kr86VTdgIIYhcPEV66ft6qFcVKlrBFptku1XMONHyF/mDr3mj4
         J+FFaKTpRd8isc2UD7j40CgyasPzFnntA3svXpHhLl54X0dXR3SQyMz4ioFoAJYYmjes
         aa89MDWXcgybnMir7ohsGwXjJ702Uq+xfGMdULbwDsdo8xlbKv1uIAGoSOTyCTtNJcvL
         U/cemjF8h/lz/QFVs0L+mhj8pEV2ITYJEsQuZZvl+9Mx8cx2iAZdj9382yQQCStU776T
         H6Tw==
X-Forwarded-Encrypted: i=1; AL+hErFCv1C5Di7R36nf+GYfYSFJHTarV7LgoAEa4sPSAB5nx3lYswRWJ2B+hRcSy8vkWp0d/TXLn3JtLnld@lists.linux.dev
X-Gm-Message-State: AB4q+uHe2wooF0GNW7kcU57K0dbEuKslBzlm6b56m1m6+ft1Rgx7jdJw
	mxyhP0pTdX+GV9Px+QL1m+ugeBsnxCLbHmJSd42VpsYS/P+fprozFp6FCSL/Cw2y
X-Gm-Gg: AZFdTZeXHhVedGANF/4xOykYXA+DSFH5Di/rJmRAg2UhrkRVaNL1pblHMdy63qA8tud
	xom8p12abyFyDbedRPzMUAVJOFO6FF9zCbEucQr/rwjwMC66zd7LK8O+6JpNN4369Y8s2UO2b0L
	DGtx2QUSr0XJgL96opd4cxc8lbv6LrzWRvHiQK23LM6gLieB3PO7K4xXpUmRl5wIuucrcGHwBcA
	m7ESa+ILGnGuiHYq2YrM+XiB4U8sHV2tDQjt+Sb8zh7grLD1FIe5dEnUN9F3FrU+UDeKylfYHIc
	mkY7LLRodie+aSKwX0Y5wWdWXXbJz1+/4QHoN9x5HQPR9C4M3yQo/93zcwbaPbn9p/RwKOQZ8b9
	aNjuENsETL6r5ypUOQU7KMwrHaDkXWpWb2K34ylbC5BEMneeXiBBf2DVIC9fLBIQokwA0oy5fD7
	Mdhn/l6uKRvf1RwjamSMZm+Duy587p/BfbGkYrScWBEolTw96c5OKpG8ae7CsPFpZzuU30dmx0s
	pofeZEMrCQOpCywa7lZRLT2+WhZgHtpDJ4Tm7YUms3EC32k0uNZXx5towuS6Ae+8Ul9EUl2W4N+
	KK5Fcv4++Dx0Vo16kqYCgJQlMS16sp0JWwMf9Wk911CzrNY5iSI64gpf0UZ03/nSSu4SHbMVxrz
	1GKbuHBTrJvM=
X-Received: by 2002:a5d:588d:0:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4f1729534edmr12782841f8f.27.1798719351719;
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm56857192f8f.10.2026.12.31.04.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Date: Thu, 31 Dec 2026 12:15:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
 robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
 devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <20261231121550.357f8641@pumpkin>
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 13:53:22 -0500
Pasha Tatashin <tatashin@kernel.org> wrote:

> A couple more fixes from working on kho-ro series...
> 
> FDT properties need only be four-byte aligned. With
> CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
> loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
> showed up in memblock. The first two patches use get_unaligned() for
> these reads.

Can you use a type that has 4-byte alignment for the relevant pointers?

This generates two 32bit loads on sparc64.

typedef long l4 __attribute__((aligned(4)));
long a(void *p)
{
    l4 *lp = p;
    return *lp;
}

David
