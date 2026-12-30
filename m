Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618112;
	b=YMiRK3kdFX5tMrLYbdX53v/n/Thbflpgwy5UriwUSuXG7JbLsKhQ79hyR/RdFaIUm/H9
	 mR2iTabtsaZNR/1QRJtLm14y8Ju3HLZCiT5T0ZzkyJjHKQqEP4Qiu7asrPPRHdAt6vmh7
	 JGKbh557b1xCSgSvWow/romfkK087R761pzVKMiPPKWPpWXhlxl3do/3nC/tZ0nf9rBLa
	 7gMGvQ1Cl2S4o+O2Lb+zaqlZGeL/2ihPIvR32bqBaG25fI7h4NDj+pW6fP2Q2hTdpRu1E
	 3UKzXQkjT2if6gQup7+Zt+2PD0onngs+Ba0HxdVoZdGQYTogEguPJqYx6ZqAMpJERKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
	b=mkd5NNAg83/0R07wJXiR6RGiusjz605NucwK9+TX1SjmTY1JInqmtuO/JBIykyaYGGwQ
	 2PigH1dYoeyDfzzYqNUCooOwGPzA4K60+KYLhGUeCGCSlM/xpgPYm9rGL4UFO57tyzGhH
	 Pnr1s/lun1uwbcpfb0141cAZEgjJ18nx6EXXipajxhVy4bOpI9Qj1ergw8MUi5lcfsJio
	 UJ+ciCJLIkxRwrk/v4uySG5pne0sZUktoxHVxZ0WWBQ5kA4TERE0KW0MfSqb6s1ajQgB7
	 QvwQWeUKkx8A2G2KJBFdvJWJnyiTe5MOny//fuD0h7BOtD6iuUzZ/Vyd5WMAks4gRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkdCqNik;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E264606A335
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 08:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E264606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkdCqNik
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso19350365e9.3
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 00:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618110; x=1799222910; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=DkdCqNik1IbnFM66hwKLIEOK+0tqlhxwO5bXUxGEcY597Y/D0fpEQUbJrjjz/bZ+dQ
         QW4ayuykZzd5ed57HoyYQiTcO68uMRhaOD4S1zcrGJ2jgr7Aivrqghmnfsg9iRLT/Gqa
         aNeWbP8XgbjV53c6MrSSJ6l1XysNEc0tgj0PLNAkSMXEV/DT1Cu504XWmUFKki9Vxzu5
         dl/GEE9BCnO9y0YI6DzbRU1djezOltyqeoW2y4/n+uHIdl3gL3SCKK5eEW4nYBTwxTgA
         L7H4zA5kBJhmQxP4QYR2s68MHso6gEGtO1AFbwMS3IaWxEPQthJPyxHR2Dbo+UnNUH61
         EHmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618110; x=1799222910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxoMAxhqZWihsxMIpwVPaYzsfnbLSQcqOrEDJEbo9Mc=;
        b=eek59/6uVWnWpWv2Ky5uY8UXyhKhBZWB+EN9dgSMy156eYUChdUXJGp20LRPC7FiG9
         htHYE0h3Q7RceJkHUxJl2k0jZEIAVFU/c6HvdLAjZLvoc9NoyczvG3mLk3ajcg3cdNo5
         +y9TfsP92B51LXz3HL+wLXsvmq6wja5byDDlaNCDBAwrnFrrl4kF7yDyac8VfLjF+n3X
         +oIofL73pNeQowqKzxUy3vU86qcLAR7C7DBJzt6oZs8X6rlZ6nkBBRhldvQ/n7pI9c5u
         hHwLSDt3VTi/DkmrQP8L5rqJsi1mIgkqj4W97CPH/XSQVTRmPPzNdLWBZvU32VPsel+f
         nPdg==
X-Forwarded-Encrypted: i=1; AL+hErFwc5NfkNE09Vyg3LI9q+oBwIeAmfbUWbyJSw0mjz/cdmJI7/+s87QYLYlsYYCJRfkGT8AOoEICKpwq@lists.linux.dev
X-Gm-Message-State: AB4q+uEMOncSX/wCbZtBOgwYT7y24jCLi2TSJaChwhd1BkEEtOVE+44D
	rDF/cIsOIDhFCPn0mnJjxabtiifBxtoh3F8D0PUBilkTNwilKQ0Y2g1vPTYEUQMI1qs=
X-Gm-Gg: AZFdTZfXYFPBC/DM4CYD+ZByAHplM0JE7POKIBZ0rjGi6dvaBHSKvkW6tOswfy1N3dq
	HuJh7SfHq8cQ/RlgVCrDW3bv5gnzfvxbviZlpjG4UxBJYD2wo0Ew4hcxVd/FaX9gMe37sQc1pbc
	pAkt8QT3sLgkM6Py2JVmY5/6S33etL7JClpbtaQydCYt35d174jOyM+twOeEijXy8rmHL/ndB8v
	3y+/iRIVPx2po8wVjry92V9U+B6+i/DotF85/lxI08xPyuoDnrJV5lpn84NYjcn3/C1EsHA6Bs6
	MnjCvOkpgg7TuovKatLOr0dkHK70x64HnRklPDxhwPth4CFbFdKOquJRZLf8lEUJBKcJo5KcHo2
	xEP9YCuRKy9EgwY1gcMChXvjSoK2SQ6tXAE9q2dwk91Uc5widJdchbdX6d5pO/Gz5nG8lAYpdh/
	ZBYzpM8rI+WJqkBSNe8ZhAoOEuWvssC9d9my8CWiR+AI2/hEKl6umSlo9R+QOftNHmUjmfy5G/o
	PF0baGIUU5WMzrD/jpYWOyxyG9o151zya/IABnGrtxmmd75OBy4fyjAJzA0rUtijiSiv4oWrDVB
	H7/qJHDwLmu5j0o8h8Q0HEe4BdNMnYAvCYZ+CLpW6vCVPz2hSdXDopOeQ/pDj0veh93Cw+LkbBy
	eN9ukVEAUVo8UkuOLrUpKylWddQHMIMGXoOjraD8s+YzDHjnx01vlqWRqkaiH2iehoIsS4IezUp
	k=
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr308377315e9.32.1798618110469;
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm52822105f8f.33.2026.12.30.00.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:08:30 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: memblock: reserve_mem revives a range that KHO did not preserve
Date: Wed, 30 Dec 2026 10:08:23 +0200
Message-ID: <20261230080823.28115-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

reserve_mem_kho_revive() checks the compatible strings, the alignment
and the size of a region, and then uses the recorded start. It does not
check that the previous kernel preserved that range. A wrong start is
therefore accepted with no warning.

I found this by fault injection, not on a running system. I changed the
"start" property in the memblock subtree from the hypervisor, before
the next kernel read it. The guest was x86_64 in QEMU, booted with
reserve_mem=64K:4096:oops and ramoops on that region:

- v7.4-rc7, start at memory that was never preserved: the region is
  revived and ramoops uses 16 pages that the page allocator has free.
- v7.4-rc7, start at a page of a memfd preserved through LUO: the
  region is revived, and the kernel oopses in the ramoops console write.
- next-20261214, same memfd page: the region is revived, there is no
  oops, and ramoops overwrites the first bytes of the memfd.

In each case the only message about the region is:

    Revived memory reservation 'oops' from KHO

next-20261214 already has e7501e73689f ("kho: drop the handover if
preserved memory can't be reserved"), which reserves the range on
revive but does not check that it was preserved.

I know that addresses in the handover are treated as an ABI and not as
untrusted input, so this may be intended. If a check is wanted, the
preserved memory map is already set up when reserve_mem= is parsed, so
the revive path could refuse a range that is not fully preserved. That
would refuse all three starts above, the memfd ones only because the
region runs past the one page of that file. The map does not record who
preserved a page, so it would not catch a range that lies fully inside
another user's memory. Is this worth a patch?

Thanks,
Seke
