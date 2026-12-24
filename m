Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118888;
	b=Ojsleh+9mYl3c3MQi7xX1q2QyuXhZ1JvwV2c6NiX7TgnXA35GmFy+JGXPb6z707TcVpG
	 5iy2srfIBzMOp0JSFYMYCNsLjmVwAWsI8Jmzd82S0BN2b38muIYHypHVRsL5+eEQiJJH4
	 3wwrGfbCWB5ISutW91wfO15UaF5YK1nNSkbLEHGKSG/E86qiPIJ2TUOtunzzTp/skFytf
	 2/0L7B2k1kX2DWj9y/wMd0h72bX5Aoue1mZGts74m5jEmrqeKYmf3KBFX3r8cqNl6b3Du
	 /FhtcgtI/QmdioSqjDaZXq5XjfzxrGIpWOWmk2AJ3CeKVgIlRxvrU2em7SowMqOitHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BP8vExu15+JbvEvS13ApFit+elSva2j9lZKrcjTpS1c=;
	b=jcN27tXbtuDaXqithH0IL+T/adi3QuqjKOFKQf+IFzX6YMvFGt+FNikrPggUquMS1Xgs
	 IiHvdLl+4y68w0dzNORwASt8uQsWYDOQm1aNL0Yi1uVrI9kBQeVHhVKXqnD7WDH34yKzv
	 SkEZs9kzeHx+PdbYbnLuMVd8t3bMojbRwQvN8wMt7hViTqNz37Xl196Q/8s8ggoXEI49s
	 dGHLNGuOPInr2TwaL0IT/Lf9Bq+gaRFsAWYrXabr1Mp2/2Xf5NAd+R3f8sR91cTpLx2BT
	 gtkeS3BnyrrnZYkBP6iGBj3HPTl6CZ+qhd8nyp2hIRHhxvq8VuDrMr9CbDf7OPwTj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+tx7DXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4240606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 13:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+tx7DXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE481F000D9;
	Thu, 24 Dec 2026 13:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118887;
	bh=BP8vExu15+JbvEvS13ApFit+elSva2j9lZKrcjTpS1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+tx7DXb9NfbtM8qro4Vj+uCdMNzTly/KPeab6wRRgNecRW3Es7qAx2PHc6FotbmE
	 +IwobhwxSMCdOVuz/84bgh8awee3xakcSoTdXEcAqmKGtfzjddKXdmXyLNnCH7y31Y
	 LPuyZIoAh1WxKU5kKEZFeB+0iHOc9xFmpBaDjMFrUBw6yo0GiGv0dhLc9uFfT75OFD
	 f1daGuYKfqGTeKtb2DDbPx976ko+NdxrgkOMcv06RIscQDpVplts3bcrL7y6xedXL2
	 1BH7891wPxOljYHMqpx2BsbXQSsV2L015tnDAOg4eB1LaBgxHw2L83EwB4GTJOPYuq
	 bbNmLbK/3UooQ==
Message-ID: <sashiko-outbox-287374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/memfd_luo: snapshot the file position only at
 freeze time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, pratyush@kernel.org, rppt@kernel.org
Cc: chris@chrisdown.name, liveupdate@lists.linux.dev
In-Reply-To: <20261224132044.879188-1-tatashin@kernel.org>
References: <20261224132044.879188-1-tatashin@kernel.org>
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
Date: Thu, 24 Dec 2026 13:28:06 +0000

> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
>=20
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
>=20
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
>=20
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
>=20
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224132044.8791=
88-1-tatashin@kernel.org?part=3D1
