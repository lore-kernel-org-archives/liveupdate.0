Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044696;
	b=ywca0ap10IyNIvovbGzBHbp8hRN/QhuDwuOixxVBYIhbUA8xV6HQ01ZLKLq1DgPgAKQT
	 PTOkSgC7UpYXNN9r2JNMGMTzsDNvOTsDUbxpzxtEWfJ5EqwHD7gRPJ1YUVTRqjOIt4etJ
	 MyKosg8TQ/7r6Mq8NL8Xim7R11febAj0i7+ysYVgtX1lcZjfExTO6bB7XW2KZGkbmcRNA
	 ufLGaGRKifkdYZb1Qs8j/2yVfgpStsN3cwsorMbVAIHdFZ2bS8atiH9w5UEj5ARFfPlES
	 pVemIyyQ+0l99mNGoTPkecvVCjJYyBuIVea2H1orUwrNZAayUr+2XG34/XEoQKMISFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FSwAIZbbf1R+cg5Nup6UZ6PgxSS+qV3iAiapQNMgs0Q=;
	b=aVadBNzqG5r5yHBlixVa1Jb4nstC6RbgvXvQ1cY7dkE9FC9Vj8wRf0LmvRqpumz9OT/C
	 N2bEqfUoRlVy+9HF8qabutszrPfTvkVkJ6qrQ8NGcNcdf/riS+XFwHKqOomjJxYDmqrG0
	 FJNgaroq22vgAi21yXoOE+j4DW0iw5X0rVOD3LSGAMLvpvbMrg/s8PBqWCdz+sthtAIIQ
	 VDunJzUJ6rtbO/XWiwo66TL7dTJcAWcvkLeBo+8Sfv7e0BjmmcFO5w9/tP5T7lStm2Z11
	 iBAOlh4RNvv35IvB3ZHDpfcEKYf9U9iXgH/0H/Qi3KNCjQcZFkQx5C4TvTcTSS2jS7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfeEGbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58BF606A31A
	for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 16:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfeEGbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F3B1F000DA;
	Wed, 23 Dec 2026 16:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044696;
	bh=FSwAIZbbf1R+cg5Nup6UZ6PgxSS+qV3iAiapQNMgs0Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dtfeEGbRZ5ZhYBx9lhFSgvv83TQitdVJ0DoL68FLDB5pMYP86lxrpS2Mj3sm61hvh
	 SjLIq/VBqDvr2KNKAjI6moXyGOgN8pHZkNUAbhcIPRQXu2vjROsTDu4n3nE7sjNBPd
	 ys1gJm/czOurQyXMY6GRIOXLqUgW/Ed3bUSyjiOd47LdpG++xnyKNMGjoLdsv43R/a
	 SiQZFeSwWEUWgBtM/Zl67hfD/9CLGoP/VqV8B4rUp8zAJhp2v/FPRLXj7VkZQrbaOy
	 9odyIQWV4marhd5zuHKU1Y/AfM8VHoSO3pkJB1SDsgdqiwCXFuKsKorIjW4sjYz+Fh
	 DVzzYh6IG0zrg==
Message-ID: <sashiko-outbox-286432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, rppt@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, pratyush@kernel.org, liveupdate@lists.linux.dev
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
References: <20261223153030.2289743-1-tatashin@kernel.org>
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
Date: Wed, 23 Dec 2026 16:51:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memfd_luo: missing Fixes trailer for f_pos data race fix
--

commit 7c995e082fa1c74862a26802cda4ad948fc069a8
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memfd_luo: snapshot the file position only at freeze time
>
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
>
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
>
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
>
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes KCSAN-confirmed f_pos data races originally introduced when
memfd preservation was added.  Should this include:

  Fixes: b3749f174d68 ("mm: memfd_luo: allow preserving memfd")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223153030.2289=
743-1-tatashin@kernel.org?part=3D1
