Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743236;
	b=CajSMmZPR6lSH+rCTo79+7ygXHzP5w25gbXBJf4jyJxdve9gnmIHTkKGEs0KaGLHnosR
	 WSJQo9rprKBoF1c0CerVO9XV4Rw4S2+5EDZ9lN4zTPh8DKeR4TSXhst2x8NSLCQtDZwtP
	 TgzEN8NMEyrVse5bZacKioaG3bJ2lmLX1WSwljjMxeH5HqNHYcNvryeZmn36MQSnCS/Nk
	 /UHUsaIyV2bDWmVJmAY4LrHfxAWBb2mamRwQ++wGQwliYeTwGrzMvcl64CwPuShCkOI5+
	 Wj62lQbMWGvaXjZ6Z0KbennSvoxlsYt2v/n5FCZlXWlxaZ0TY32Tl9SWDT0QMqVKu2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=;
	b=3hHRHcgWDUb4kepGQh7XSsuimYjWhBcfSPLrZBTkqhN3kL1nUvTg9l7qvGbaPxv0OpN4
	 lhJolijUyTA64ftjEzbOGdbRSVAbUjPhH9CIpU2m9s9xEocuEaEJapaIEdbxraQx9kI6b
	 iZpxPNoXHGmtDV/h0/Ps9vIjAGPt4By8263jlXDaF4MCidQtA+S8akQMuaeFgxUXChMgN
	 EzGZCi3+pKTXPBP1QCUoHg7fPAGfOfhUaJDVKMU91MW6ACSFTM/koC9PKphUFIqAKDNjS
	 PwkjOb/nq+bIjy7lMZyYkzVvzcX3XJXAYX9r3mbcCUQoPJtkQO6k8k/x7AeJswopv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhPtmpN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A285A606A31F;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhPtmpN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D1C1F000C4;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743236;
	bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhPtmpN5/pongwT7VjMnvFHHNzo9pbgxKDYw95q1743xQZtG8veZSTHQsJvnk1s08
	 4pDcwNrf3nzKFFXJtj/ehdbHOfP85QyVgtpJvDZYNdibFU1TQPfRzgdefiuGsWy+MR
	 J8xB/jOpJL0Tb/aWF5aSH+cd8wj5CYcfg/veB+VNV/Cl3hJEGuf7VqQrU5J2Q/kTbH
	 vYTSqrKwKmsKkdzK6AnVRvibW8P4jotQ54YGsjFg+546sm/9ypULDgKYxG+LtRV9j/
	 S+/BncWMEQBETqPvWcojqF7LGUgQjnxGpCh1kN43Oi4qXq6zrK0578/I3jlSqLvAqm
	 91Ixfv/YB79OQ==
Message-ID: <sashiko-outbox-294160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-3-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 2389556a648115cac4e76891d5fcada9810d9855
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a misaligned-load bug in reserve_mem_kho_revive().  Should
this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D2
