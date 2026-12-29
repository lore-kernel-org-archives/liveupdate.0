Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571170;
	b=QZlfufVDGTr+piE3G8PBQa2R26hHlj8DThiLIJgXg2OsAnXCroXc16PudZ+3DeaJUS+8
	 zkgtHHiURvqXTCiHTQy0TjdxTnsrzYi1F2BKxKDAG8BQQX7P2rWqph6Vqwu2F3TWQ9J82
	 /uFB3W9DhWvVNBPbUOX9Zyc1L3DdSmoP8O22y5ZjWeSnEoS44eEtBwh87TUlrUzTJFVo2
	 eh7hRm5ZpPfhK10yABJxtzwiugxd0PtBIeg5UCD9y9zYREzEY8/0HMZU18RwUkUyM6XBs
	 UJZuRZPRq4cfbvx8HI+QLD4OppLOUxvGSDzNHtou5iuUVxQXbHocUKjoHJIJAiUfE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=utGukAEFtDCenmj4GrI061jsRJ8r6Gr20mTgR8BNRgw=;
	b=HqlnnfqouJriHqdUUqe8a9GfiZy4YnSwDakWYcAzWKC42j+aGIHTaeZEouMzuiXbxU7G
	 nbeyv7mVyFIFktb2CUXqks2OopxCQJVDZqXsWULqikuEukpCSzPRGcE89GDTVuR90/xQi
	 gu4oUHUMI5haiGTAypvmnkf30WH985hJQ7eMZFVfJ2kYmuMNrg5g3bHNH3j8RuTOae8LQ
	 9CnErju8ZUd52FxdFw+bi1uRTOgtRlCgcLyHmQ4kd01bQ1W/MUJJP3ZxYSsoIdcBh0JoX
	 cvZ6iPcGzw6SVmvlacMkWKhrgWj2jHxxlPZugHqYHaxRxRE8oIUNX8sHh0C8tx6WQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdhhpW1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA97F606A31F;
	Tue, 29 Dec 2026 19:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdhhpW1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B94A1F000DA;
	Tue, 29 Dec 2026 19:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571170;
	bh=utGukAEFtDCenmj4GrI061jsRJ8r6Gr20mTgR8BNRgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdhhpW1kiuloFz7PZaXftgia2FOisY6Htn1ypfhX2HQ3ueu6zP3r1VCvtVd7xO+R4
	 S1zoP4ht7ieqd+ajOE+um34s21tep2PhiO3w8Ml2YqhXXfci6JLL4co0FsS++FPNZX
	 8pqqYCahWb85qq1iIHvid+eXHLDTvmbp1dSzRToMprOHEl+4mp+VjDpRgEaZmON/1O
	 6z2J5yGgvBhoEjdOSLpC/YRCZsTYc1/j7zBnr0712XX6TOK64vZ6TPLLUpzVmM6dx/
	 MlNapO1OkSZ9tnMArPWGhwdnf+BRRUg9sOfah7+ln8BiW7QAGLID9AhPMVz72a0awW
	 0e3ytLgM8Vf2w==
Message-ID: <sashiko-outbox-291967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Rob
 Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, devicetree@vger.kernel.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>, conor+dt@kernel.org
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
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
Date: Tue, 29 Dec 2026 19:06:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of/fdt: missed kho_set_incoming_failed() in
  early_init_dt_check_kho()
--

commit 432a9fe9103be54dc3320c5819beb5408b1df9b2
Author: Chris Down <chris@chrisdown.name>

kho: expose handover status in sysfs

This commit adds /sys/kernel/kho/incoming/state to report whether an
incoming KHO handover was absent, revived, or failed, and marks early
handover parsing failures in add_kho() and early_init_dt_check_kho().

> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc9231026224..7dadaf44833f1 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
> =20
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
> =20
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }

[Severity: Low]
Can early_init_dt_check_kho() leave /sys/kernel/kho/incoming/state as "none"
instead of "failed" when a DT handover is malformed or incomplete?

Right above this hunk, early_init_dt_check_kho() returns without calling
kho_set_incoming_failed() if of_flat_dt_get_addr_size() fails for
"linux,kho-fdt".  Since of_flat_dt_get_addr_size() returns false for both an
absent property and a malformed one, a corrupted "linux,kho-fdt" is hidden.

The same happens when "linux,kho-bootmem" is present without "linux,kho-fdt=
".
Checking property presence with of_get_flat_dt_prop() for both properties
would distinguish a cold boot from a rejected handover.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798561164.gi=
t.chris@chrisdown.name?part=3D5
