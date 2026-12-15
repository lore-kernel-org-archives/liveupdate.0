Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369222;
	b=ao+5hu8lbV0tOmrIHohKRQ6SOHacXlqI4BFEvjlRE8tc6be5TnuRZOOAQ7bHIZRwCJBQ
	 3HapaoNbyiRq4UgIPYTOhlUb5cG6VXsoesRRelfU3Z1W4oipCKEqUT2VH3keWpSANkluA
	 jBSbfdawTzDTiT0ogwh++JdhZ0AlLtwmX9+oWca1W4TCQF/JVy2CKjgMLyDWGsfM/NGXW
	 2dRIjWvSWzn1R7GA2JDiyzrO2Ou1Re7hSUUTphQrRmlKgmLg72ewAHyVIrPoiik8+S+rK
	 wqgXV62EY204w8Q2dpdZZHt1SRaWdbNHQ2kaPct5tWmfE3MHu8jm3Y1AoNTevnc7AuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Subject:From:Cc:X-Mailer:References:In-Reply-To;
	bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
	b=tZ8pK1e4x/ALKezlYbMpTwdtmjzILk4/EtT9AK26BLak0du4JUHQtERvjxKRUGMAnUDe
	 KZGJIrE+DAUyn7CWu6tsraL0XMK3Q+CAmDge5VlJAEzUZwQCf2lPv4O8XLgV0oXWcF1iv
	 KSSNJi0RmTKEJ5S4SKoVWGEDUMAKKbJNy0cudcGXC0Fa7Q541jvfz+MVM4cFDV6H6SNAJ
	 nneo0W6v2VKaxRiMaKGF/t0lXePYI+QDcAgTpfHjdnDFsqxozMMA0pEz8dBaKl0tbRe1A
	 pf5tTJW0/k+iZJBawUV6kvh1Hd+dODF0PMdRMiB6Dg1Ss5H20OeVD18bUZGBFUu6fLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QmgkgzDy;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E2F606A68F
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E2F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QmgkgzDy
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce13249fff8so828388a12.0
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369221; x=1797974021; darn=lists.linux.dev;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=QmgkgzDysMeuND2v/B8utqYK07zYMm5pDDxEmq0n5YhE1WXuMEA5sbTGKVSbsVkXaY
         X2bd6lo7N1f1WwSaijIHI2ef+A1u68l/I+H8FOn2NeiJtJ8mlW5kQh9+JEp2eZYxCwUd
         ekFQBgI/eQQ+AyC6QkuBvqmy6bUoEdTNx/dpUVDAwESLzLIy+cRIfOtbANPhR4KgbRSN
         D7GGHmGxV8Qa4mMEDXGKnMs5JpKsoLmSid8aKqkorofm7USgmC1s1+9NT5sC8FLkJtOx
         iu0DtS+s0V65YNiOoliB/CcXOkzj/5VScZxgkQ/ZgrrpwGOav1dOAnrRDJmSOnc0Y7dU
         zTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369221; x=1797974021;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=F0Oh8EoHo55+UoTN05GNS/MzTzkGP5Z3idPsJa13ZKqkjpJX8hjBqXBqU81g8LEesf
         u9ZGJdwStpbo9jtcEIaOMOp0nsZity843v5DTcj/NwJV7AUR5GXiiAk1fPU0BNuaGYyg
         VFkL4GuBhZW8R5+mk9hbGytFJSFJY6WY3PT8J9VK+F2QHQpKvqi7v61UvJNixrV7aAVD
         qBRscQWglHD8+U1jZbi1QsorWUHPlWXjE7O8OmcS5dtF9wszt94dtnWV7gCJVgkVaxhs
         59t+NfNEZRFO5epVVZKK4odQQe9HqXxtmn0R5yw2x49FHaE8pQ2lIuJ22rgUEQBXDfhP
         OWUA==
X-Forwarded-Encrypted: i=1; AL+hErHYJvxxn9rfoZCn10+6XYPOPmqp6XIIAW5eMycCwkxphEP1C38aTcvgfGcLt79Q8bt4+GIe6Inv4PDj@lists.linux.dev
X-Gm-Message-State: AB4q+uEkhS56C83sdwdpk8+molRdnDprYn2JusxtGsIhpthEIC0tuYHu
	ClSxjp9M48XmZvTrzIG/jaF0AXFlL04viahZ1lhbeaDWjy6SQJxojBkQqlVzh6Zr+A==
X-Gm-Gg: AZFdTZffPvwIMnnwd8ZDvcqaxTuW93yjlZBnDLuClh6h7y3q6EbEL0Dn8XV7Kmu+VGu
	6TyVMSe+Zfwpn38d8sqBJi6EDr6ZPHukSyCjSEplZLe1eIqmOtRUDC8SpKm2wmh8782bQ7dQR6B
	radmKyWAeA+3s6PHr15SnAUyS64uOS3PvwiFnbU3tqUCln7nSNOVfq719YgcYz6zPHqp+cAcVDy
	bqrcR1TZEWCb8VX3dEmVpodpbEdzWTj6xI3iIxOQj5/djvvMwUh0ac+PRD3yEtXl/t40VlrbZD5
	q3LcGzgY0HYbrmnYpcJ664H/5WAVnU28RRjNUd+p1SNI10qfLzNGhq1yWhM1ISn3OKKpeQ6KL61
	uCPSRlV6X404W+89UF+Fj7TU2mJFdPFxw2ZIwzAPTnHzQCpB1te9rWrle7kHtVD0nXGeN+h8Wnx
	3c7yXaxNxxWD1ruuWYAZvPMA4WWdhT4w7UbK1+/08cg9abKd0jlRbmNCoMqySt33+2FTgEf0eSi
	41BVYf+kj5w2CWDhDCRE7+gJxjbbm1D0LjXZbMz9vp6eMd66QsZcKBd00A/fbFrEA0Fn2k7/zHL
	nJrQhWLsvRcfSc1Uy0GXag7vjw77rackczwmg/V/9kbfBgJobQ9HzmVpG6WDKjXjQaa6P97NP4v
	1rxgsTvoWAw==
X-Received: by 2002:a05:6a21:398c:b0:424:6b15:6a74 with SMTP id adf61e73a8af0-4285fd9d209mr59896637.39.1797369218587;
        Tue, 15 Dec 2026 13:13:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm342497a12.2.2026.12.15.13.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:13:37 -0800 (PST)
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:37 -0800
Message-Id: <DNLM7NDCMQ4M.1EBKWQ5GYVPOV@google.com>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
 <sashiko-outbox-269285@kernel.org>
In-Reply-To: <sashiko-outbox-269285@kernel.org>

On Mon Dec 14, 2026 at 10:45 AM PST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] liveupdate: module UAF and FLB leak on
>   liveupdate_unregister_file_handler()
> - [Medium] liveupdate: FLB refcount underflow race in
>   liveupdate_register_file_handler()

The first one is not introduced by this patch, but the second one is, at
least in practice.

> Can exporting liveupdate_register_file_handler() to modules cause an FLB
> refcount underflow while a module is attaching its FLBs?

The file handler should not expose files that it can preserve to
userspace until it has registered its FLBs.

In v3, the test driver in this series will register the misc device that
hands out device files last in its init function.

> Can calling liveupdate_unregister_file_handler() on a failing module_init=
()
> path leave dangling luo_file->fh pointers to a freed module?

A file handler should not unregister while files still reference it;
that would be a bug in the file handler. For modules, the reference
that luo_preserve_file() and luo_file_deserialize_one() take on the
owner already prevents rmmod while there are files.

But there is one gap, and exporting these functions does open it up: a
failing module init racing with incoming deserialization.

liveupdate_register_flb() requires the handler to be registered and can
fail, and if userspace opens /dev/liveupdate for the first time in that
window, LUO can link an incoming file to the handler without the handler
knowing. The same window also lets an incoming file be linked to the
handler before its FLBs are registered. Built-in handlers cannot hit
this, since they register before userspace starts.

This requires userspace to open /dev/liveupdate for the first time while
a handler module is still loading, and vfio-pci and iommufd need these
exports anyway, so I don't think it is a reason to drop this patch. I
think it is best fixed in the LUO core, e.g. by letting a handler attach
its FLBs before it becomes visible to LUO, and by WARNing if a handler
is unregistered while files still reference it.
