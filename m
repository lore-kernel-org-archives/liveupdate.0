Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364474;
	b=ne65+Fb+vqOdvLSmcT+kMPMbD5B5IUmz9aPPMQ8LVKIidlR5/jy9Sp06NfwWGL4fVs/K
	 d0NYw8dai+vlBbK56Ctqbc5NrilL9nrS9uSsSZgybp4lgu8UKcwzHBSzUQujgTib9q6EQ
	 RakxKoIh02EBHu8eGTqtSJk7thqL1svZa04VwVnkjKtPbdM5I+cE5OC7VYLkor1H8USNx
	 Jj1MrjGxhvS2SdRZnFdZ/nBcvEtKPAupzQvla2gD0WQVfWxyWEB9YN8jEqWMZxrosJUSl
	 4m4F0GL8NAoLa7nl3aT7XNPpAVxHEKrumPiqJ7yLXeCMLvw+zz7ZSd2Rese1jBgtB6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
	b=3DwsdsG8oUsKMo12BzYsSLQNO/wfxSpMgDe2huojpdtQBl0iDlHL+TvCZZcHAYuHYpoA
	 JIUTmhwBTYoHL50gxOpUXUCfomFGw+6YJ257mj8d9K1MCepRiLlYHSAn6z8NWJCjNxJU0
	 fEGb3AzyuQoDiDdPkF+blUtOU5DKcCbThpnUX/hclr9m4bj8fYt96OgB4py5o4Lk/kUYH
	 QR//RqI33fZA7ynaRxLTZaQZ6zYWZ9zM8dhNElGCpDmaZNYj8WJ4P96qh98T8Tzf2B/9n
	 ju1tH9aJTkOvUkaDRZiW9xOtkl01ILd19yQQ1wyT5i9GrDeTY1eIq5c+cSVtg18Mw1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f18nU+JZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D371A606A31F
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 19:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D371A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f18nU+JZ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so215858066b.0
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 11:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364472; cv=none;
        d=google.com; s=arc-20260327;
        b=akiuTaLQiS2DArFE1g/Z3TD8yKAVYWJ3eZlTocKOt9Z4RS7HaKUcPJ6EaP+reylOPs
         Xjkf61rtTCCgOc680UX8frLY15xAZ1yRRLp1g/qIcTrBe33T/hPxHCc3W1O5hIanhMCW
         FuEdVTfJqiLVJRgG8nEFuwC6w475TqimC1/k69NHiEp22H58Fu+MqcUmzICtLQPv1KDq
         yCjl4xgMLGczHYOy1/fOP8syZ1nFv5NzgrBOx5owT8h8NC4/dwto9u3JWsNr5LIzoHwe
         dhTJkXyiioEy+byLA7Gmlwbqn96nIuwvAc+C2AL4UyOAsgSRGGncNSJotzBgFXtsUrBS
         zLNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        fh=7aWq/ilXOpmdPdTpQpH0gQfLftZ4FbhJUWy2hWL2u6k=;
        b=A37yTfQwFZ45US76Tdkndz+cSyMoi3R/pd5elufhTQlAeWii0De8KViDSJ8mNrM7qB
         79WljiNJnfxBLtpBIPa3FHQLRs+1Qg+K7J2vrVWEtLOyUWRsgaJ7uPyvaC5pPhLSh80f
         HvC6AOpgfqFggVVBUEBYdjrkMNO+U5IxmW+ubV/W5Lm1M0vWPwL7zx9wC6XmQ0zvDO7h
         6MU2VcUdVYBgbswP9wzWVi4vNCN642yxaDLBYZIF1kAv8trorFuo3K9yuz0Pj7MkFiIz
         5GAt4IPwFulCOAqI8bcs/S4og0N39PsS8dDFrOyrDVKELyAK2+9FAj8cW9iGvzzzWiYE
         w8sg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364472; x=1797969272; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=f18nU+JZHNW8mkWr43urpCqA7u86NzZ9JKrR7/2USC3CmHrXvuCt0p7dJERNcw+ouZ
         jTcB0Lqa9S2jpSvEPWtW6i08GPk2pAWThiQtm1oKPW4spLZ1lg1+SUidi2bZmWoS1Yi7
         tqdag6tUHkeq4zvlBPKU35ab7Mrl6a0llskuhOpj6BKTZMIwjYtlJz9X6M8N3Es44Hic
         f5+mh05mQbiT7WkhbgUuprAVx2FucZkj4I9RdfblD6ceD5RBpTtALAtFsiZOrxGyMu8t
         CY7gxfv+lfhHKm/ZhXcz82Erh26ge2qSv3ByRd83jK00S2pB3rh9Os1Qaph9dDSBnB9F
         mnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364472; x=1797969272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=Rbym4JtpN/nptIzAVbEGAjXioqzNKc66cTDrpaLVikJuwjZnvtgz4egOkp7HOEPop7
         yOqXn6aLH0QLuFF53VB2wUjFdEpBpyYq50a7ggIjvbMtoXStBBv4elvaDiLM2YS4qUqA
         6467PrSW1r0AMj8i3+bGwGAJFkjyScMGHDkqfmHOVMkr5MGEjkJWuh3v2QESeB+pM01l
         3Nki4+v2P/cQzxZzCr9kFS2CqRdNzW0W9nLMN59xlBgNnCd3qISyffWu6bQEkRpNP/nA
         1vCCCVBjYsm1DnbsjiuJRJWMklCxbbM/Qk0jNomHaUZH6VJYDXrQwCshWCEcefFgg+Dp
         Z20Q==
X-Forwarded-Encrypted: i=1; AL+hErGvaDQa6bQ5MBgDAaqhPCCgVWfMJTU6dK+UBH6mCJx2lR9FnB9BaDilxtuZU2HIejv+FGMpw3wmv4QJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGondrWFuNzz1Clpb93tlTCgs4wmAVJLsoM7L1G8U5/RmKRZLmc
	6qBwrgEbf4p3WDuR6AZv2HBbWsn4OzGuYp0jHFfWlzcI9NpsMl1ijO9N8Ied4U2lPaHHHBB+BoJ
	yaE9LBz64QEzMXnv1TkfYfWbMVADrpRnhYWhGVwnb
X-Gm-Gg: AZFdTZcIsG++np7q5orwwRuQvMwHmd9pa3iQL7JuxNHdNjAXL2xLYVZ7EL3ehsvQQ6c
	514NKfsBylT9iW7r2AUPYkjTM0PMi+dI933iZuzDPPUV4+2mSQjngvnEeQeby8IHgOzd7elHfD0
	ESwoP9/gYfUis1V9f4bagbT13V3eRfzeoO9u1EAx6Xh7mTO2nk+KhkFa7vP6g661HGODnnR1d3W
	44Am6pmF/t1yrg9MBzP7YUZ0Uh6gNxVaV/WOYxeM1bqtNwD/nvOQon0jiQVPaUyyczaNXc9JoV1
	WtrXbr/+rrnq1c5K4tIAC2winQeqvh2AFeAhV7Cqnw/MVRK6ZZ8EuqDp7jYiqv0bX80PB/Q2t50
	iQpM7mboB1m3PGDOz+5SXMkvwtZxS6g0jWf02aYehVmK14F8k5eRHnTOgMVY=
X-Received: by 2002:a17:907:a0c9:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c566e759177mr53142666b.40.1797364471746; Tue, 15 Dec 2026
 11:54:31 -0800 (PST)
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211042352.276765-1-tatashin@kernel.org>
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Tue, 15 Dec 2026 11:54:04 -0800
X-Gm-Features: Aa3M54qk3GAv70o9ht_6iZdOCJK7P0ANdXfLptIvIXJVK1k48zyN9hcLvDQb_Fg
Message-ID: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.

Will you be enabling Sashiko reviews for the new list?
