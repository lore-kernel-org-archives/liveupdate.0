Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047008;
	b=YJygZj+nDhxsg6VfZMkQA0b5JSGKJwMG5LMWYJswERZF9++58MAjVOUVnUllVP1Tbtw9
	 SKHAvIROda1SkjQgcGShb2mZvJ9OhOd05cnpGEXCFRosH3eC6XdqbcrzDhH7iormsXdE1
	 0fpOss8DGcomHDfckmTSQTo6r/zMj0mvEeqJjlQHaHLcYagZZ1q8BHz58ROp2hCjMNnbI
	 cuFBOlg68zMJFlqBET7jZBJp8qgknlj5iJYDYLUC1hb2kNdUR/N/PfZtzMd/NGfpBHRsr
	 cuSYW51fWNAUsnm3NtvVKWcMqVX27z7VjdYOuuGHsQagh45ojuPBBwb6yBo8kKv5edQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dVWHrcUcsdQRRePMXsYrsOjo9CkIvXiqSKUeOsWOU5U=;
	b=aezNyvAc2HSm68MIq07Zy/mONiCd59/0wLoo8/cmt51bWW3bRSBu79sqL1isGmSFyyBG
	 LcXogg87V91TvQZ+Z3ErQVcMjdBYK+VTDjJsfnvma250bgpsHoj5kSmUQtzIrgO7ZENvC
	 r6U/9bY47U/1cMnEd+i2sGQnnakpJYGIRas6xe7UI9ShMJu5vgq3XwxYwzY1nUzCAti5l
	 M+iGuNszznQ23mv6WBYhbiUQDJnMa11g8tPsOhWhUlpuSlqxnD4KnfQ/AQacwOdKOosIT
	 /IlDqlH1g3dRtI1qbg42r2GNyjlSGRJnuyWo6SHKABAcsKT333hPBaMvqLDl1YxjXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPKe55CW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C543A606A33D
	for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPKe55CW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095071F000DA;
	Wed, 23 Dec 2026 17:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047008;
	bh=dVWHrcUcsdQRRePMXsYrsOjo9CkIvXiqSKUeOsWOU5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPKe55CW9jQqJkIfOdELl2AAnZ+EIcAJRlogyvtRdNc9HOsZd6aA6zFcAfcNHqGYr
	 8DNcKfjllbxKovignkwo+Bl6H5E7BAeVtgq33CGcUxz7WAY18WoVCd0mycOmeHtqBR
	 UT/RYW2uB8zL05gPDgQaz0V/MyGC1b64FGUUt/rMxFoyyy3UC3cCZB1eP6kqXDEJi3
	 +aglcQZMm4XwPwvIVutPcC8EO5wEU4vN51ZUyMk6wXLs3Ls1cGPLB1yKH5nCy+yIlk
	 Z2QnwyZLx/F3BwST4YujcgBdx4gHJE9VGgOIUaYHfOUSpcxXnGgXXSaxgyKBU5dVwO
	 5wZCY402rBPag==
Message-ID: <sashiko-outbox-286486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/6] liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, corbet@lwn.net, pratyush@kernel.org, rppt@kernel.org
Cc: graf@amazon.com, liveupdate@lists.linux.dev, rdunlap@infradead.org, skhan@linuxfoundation.org
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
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
Date: Wed, 23 Dec 2026 17:30:07 +0000

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223171414.2923=
988-1-tatashin@kernel.org
