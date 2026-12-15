Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370145;
	b=OcjYHvciRUplbeSiiw9Fe7qp1ay+5QBo42ir6rdGzqgArbAQ7n8DoUaoScBmg9YoB7w6
	 nr4yLZ/VhI311hPPvIvuMQsx1qrAsUfs6rkVP5VMVy71/vJQ810km4NHnqO/J032dpSbb
	 08C7LPVNRegQv6LpUZPN0YCATlDX/MvBatJ3EOQgVgjI8A4XCVfZemN5K3nBxhbGNTGEL
	 dTIQLnnsDcfSzBh2l1V8P0TfiGDBeWZ2RoRRLiUWhhhHmLE4WpwUMYAZEQU/UwEDx7W4p
	 YvSBHiJaEsf7LihuaEfeiX1wzcAXHSnPCyuOxkLp4CasYKX2WwEl1EsbRyQgkMV+Bbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:Cc:To:X-Mailer:References:In-Reply-To;
	bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
	b=FGjPsC4LgAV+1tDJR3C9PEumPd7JWd4DDPE6OCFRIOsVNOu4/A8ygeM2SauriWIaMoIQ
	 3y0+H3/GTi4wS/al+Gy0i9nrKW6D0cY/czM95/b9LIXd/yRPtbZFEtAllJ+Mw6ykJVi7u
	 s/zRxW5JjjtKbqEVYnXd2paxcRTuNZIS+T+a7XDup2cl+lUqHJaPUTPc/s+Eu6ZxfY/jA
	 Wy4+RDbFCVRsL0nFJAQQ7sCq0vKz5wDU93ObOSr2/2qYFg+Y9Ko0mNktCx4CjQw/57Qqq
	 0wnmrr+Ok94dz8cXdxx6sbSKMociLcLw4DTu1EkVMunZ7sIpCFmwRcpy/nLzLAvKSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUpHv0+X;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC935606A31D
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC935606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUpHv0+X
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so539769a12.1
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370144; x=1797974944; darn=lists.linux.dev;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=jUpHv0+XmMnYG3WtW7ZyM7wkF5r52EsyXQ4J9IUnFaNjAmO0dFcV7NM1Cpybw9N0vn
         WrSh0VrKDh/pMOI3sK62xSL3237HXcCL5KFdcbaoWA5D3gTfC4R9rCcH586AM6hqT7X/
         5pEeuf/OQJoc4U7ZPp5Zdo+yN/YU8j1ZlrBwjthpBrBQxRco1kSlB68dGYq+8mrEu2v0
         m9rdS2vYZ0I5YQ+LZTnZ4PaphTr+RUv9KH0mFTtZ7A8xv6xSxKWjWdkJO7umeBqK7JFq
         wnbmW+CUEULCpCSqWJlYLgTV8wpCQTNTIT+0siHpIOdTHBfvpxDHHZd5dZotc0fllKD4
         A1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370144; x=1797974944;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP/7VKMkqZ5L3BvFPM0uE/ZTbI1PmnVBzbpBGZldMw0=;
        b=I9hPyd+XOorJsc4HZs/eVPEJYxjceHfWG1AI66PJRbfgvRLk1tCjqqLVwg5PrBLQJQ
         4yy06bRqMN41AN+XgyWPueLA5dLF6DtXnRCY9eQRyEDKVl/X/Q9bqJTqqUkNJ41eGoRs
         Z+SaYgDBJ3W7wksK4kte9lOtVassJjLzIBllvQppkhOLGZzkqT/9x4aint7wl1LpSpDM
         3GKeK/2Mwj2G7fpAqMMoN4WKb2wLcMSOGd1eUvEiXLLpJIIjnurRZl7NMEHsAI/WeSQx
         gDrZjb9bRWFDMMSFxgcnjHJ/1IopHGN5v3Gj4S2EMWIYLhIUA1xHIv54E90Xx8xddC+L
         uJIQ==
X-Forwarded-Encrypted: i=1; AL+hErEb5/ZHaIYTrbZ2W062CqhmQwX46/JelGq6hSjxfDNhwBgOig8Ej3LTtv5J2Z6OIIYGRZyq87ZWAtkx@lists.linux.dev
X-Gm-Message-State: AB4q+uEhelpjIw0Zmg3LzFZsXTxkLmiEjcjjUh4w48sZZ9OwfRFcyKD2
	0gbV7AaHybB6b0TwS2EeMFG35sNpLdXvg3Jvz3mX5+psdyTdgjzXQknYNU0wB0cBqw==
X-Gm-Gg: AZFdTZfviAxuOABomvKl+Yvr7MyLmWCaAFZsjfvGDnCiuDl6v2uIsB627YC1gQIBw66
	G6Qcchh+zl9wo9YsiD/4yUjd5oLHBByZJLmOCYeLCQZT+G5piMW5CFfdDlV8hjbILu71ntqtAfS
	kiEyPE9RyFHfLgQ+WEQeEniOjxkEY32VOIwDSOV+2nV1mR7up34ZJjeQSKc1n7Ja5WENsY19PCY
	gla9jP7K0vCwLW+h2YZ3ccrbECmSm/gFFqz0addektqbL/dwVSswgXEYCaQ6yFd/FhCyVafLzZ6
	gBwd3yPkYyx4BPrVFtZf1DYINiiZfYqdMHm0Ke8vVdoY4BmuiLA3i2eC5zzp5EiweaSUfsRhKdo
	NbFOTuJTGFe06t1H0q8j+JU23X/2zJK83UWszMDDY2j/u3+Mzr3OekW0OfOO/PWwtx+1UpnFFEj
	OmdbSqArcOl1XGgJGZHd5Pa6Fg/LTuS9HzfneUv2sHM5lZAuNsfJFPWGBr6+GlYGSIr8ZX6TN0x
	+corDJLloCwk4pK4goMVEwy2M1uBBHWcv4qa6L7p5YwnRj5MSKtXNZh2e75p6eJ3vk5XLwAnw8t
	Hy7AB7grkSJcK5Q2E9O+HeWvDhe7aNpwqFRH2B9XMkcFmYHBOum0aME5stHPvOh2/klGnMP9TuO
	F3D7HtTBzjw==
X-Received: by 2002:a05:6a21:3282:b0:3eb:818f:619a with SMTP id adf61e73a8af0-4285fb960e8mr117516637.33.1797370143557;
        Tue, 15 Dec 2026 13:29:03 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6aa5csm333563a12.13.2026.12.15.13.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:29:02 -0800 (PST)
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
Date: Tue, 15 Dec 2026 13:29:01 -0800
Message-Id: <DNLMJG3N00Z0.1M65T61SSGZK@google.com>
Subject: Re: [PATCH v2 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <sashiko-outbox-269421@kernel.org>
In-Reply-To: <sashiko-outbox-269421@kernel.org>

On Mon Dec 14, 2026 at 12:19 PM PST, sashiko-bot wrote:
> Sashiko has finished reviewing this 18-patch series:
>
> - Patches 2, 5, 8, 9, 13-16, and 18: no issues found.
> - Patch 1 ("liveupdate: Export symbols needed by modules"): 2 potential
>   issues (2 Medium)
> - Patch 3 ("selftests/liveupdate: Build objects in $(OUTPUT)"): 1
>   potential issue (1 Low)
> - Patch 4 ("selftests/liveupdate: Support building the kexec tes..."): 2
>   potential issues (2 Low)
> - Patch 6 ("selftests/liveupdate: Support test definitions in vm..."): 4
>   potential issues (4 Low)
> - Patch 7 ("selftests/liveupdate: Support kernel modules in vmte..."): 2
>   potential issues (2 Low)
> - Patch 10 ("selftests/liveupdate: Add a test driver for PCI Live..."):
>   7 potential issues (6 Medium, 1 Low)
> - Patch 11 ("selftests/liveupdate: pci: Add a test with an endpoi..."):
>   1 potential issue (1 Low)
> - Patch 12 ("selftests/liveupdate: pci: Check PCI config writes w..."):
>   1 potential issue (1 Low)
> - Patch 17 ("selftests/liveupdate: pci: Test ARI Forwarding with..."): 1
>   potential issue (1 Low)
>
> Detailed reviews have been sent as separate replies to patches 1, 3, 4,
> 6, 7, 10-12, and 17.

Here is a summary of how v3 addresses these findings. I'll hold off on
sending for now to avoid spamming the lists.

Patch 1:
 - No changes. See my reply to patch 1.

Patch 3:
 - Added the suggested Fixes tag.

Patch 4:
 - Build init with its own rule, which creates its output directory,
   and include init.d in the dependency files.
 - No change for switching NOLIBC in the same OUTPUT without make
   clean. Like switching CC or ARCH, that needs a clean build, and
   vmtest.sh builds in its own OUTPUT, which it removes first.

Patch 6:
 - Fail rather than truncate test arguments that don't fit in init's
   buffer.
 - Avoid expanding empty arrays, which fails with set -u before bash
   4.4.
 - No change for TEST_ARGS being split on spaces. Test definitions
   only pass simple options.
 - No change for test_check() running on the left of ||. The only
   test_check() is a single command.

Patch 7:
 - Avoid expanding an empty TEST_MODULES array.

Patch 10:
 - Register the misc device last, after the PCI driver.
 - Check that the device is bound to the driver under the device lock
   when getting a device file, retrieving, and preserving.
 - Don't allow unbinding devices through sysfs (suppress_bind_attrs).
   The tests bind devices with driver_override and drivers_probe,
   which still works.
 - No change to KDIR. It defaults to the running kernel like the other
   selftests modules, and vmtest.sh passes the test kernel's build
   directory.
 - No change to ->can_finish(). The test binds the device before
   retrieving it, and LUO caching a failed retrieve is how LUO works
   for any file handler.
 - The session leak in luo_session_release() when finishing fails is
   in the LUO core, not this series. I've Cc'd the LUO maintainers.

Patch 11:
 - Treat a PCIe capability older than version 2, or a truncated one,
   as having no Device Control 2 register.

Patch 12:
 - Write the marker in little-endian byte order.

Patch 17:
 - Fail if -x is given more than once, names an unknown register, or
   there is no bridge above the control endpoint to check.
