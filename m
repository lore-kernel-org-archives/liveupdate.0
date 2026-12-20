Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802880;
	b=kjdXmO1+qauuuXX6lWv5ozZIQxQuD67v8c3Q9yC7JXnoCUhg9shLhWDKORioa5jx42Cf
	 0kRtfHNTQaZ/BkOgjLCg0AKIaCEclBrtaY3tBMqf9ryPd1ycBWTJZwtE39F8MbJQo0keI
	 b6QL8O1NDuUNR+8wPoSVtxvmrEBrexPO4MtzjgmfH2FbW42bjxyGxxybDu5DgRhJmxNZ6
	 NUvVNIBnEjjo0eWrrHN5hwDEgvLXNuJykZmHe2Y4VIN/ZQ+x+6Ae0nvhsMSbt0pJIcryT
	 VAzKSr/3QrRXvI7AXxc1g70HPnprMBGbX6pbp/GkgoopoWjsdCSe0ckKfdDkfefwZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
	b=kG9VBd+T5x1tCOSPpSd1q4rAl5gByZ+0kQelxtDB+jVSKkMiNCPSTtHp+uPQUHWZUhKL
	 ENJmqmDhhXHnVnGW6wJzq8w3WiKCS7QY73gAB1E0vOJsLc6+zTno222Yq2KtIpDlFHES5
	 Mqg0p0tTdp1OJCHV2TdWXwxcVAtG4n54QvUH/WHPptIXXBC7+gan40P25lhiFZFW7kb1W
	 DpkPXHMeDQ8322oFnFiKS/UetncdI9EbsZfj5MAfbktM5C0S2ym28Bdwrly94oNob2DqU
	 jGcC3L9tNAleIY0MjNAk8/BujvHoe6PieYVUSUHtKqkjRH7v6TkDxE5qHAc+QRI5A5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wJ05MwDo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8167606A332
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8167606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wJ05MwDo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2717711f8f.0
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802878; x=1798407678; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=wJ05MwDo7m1SratAEXK5gvnSniyAbue/j2A6hRmqckB1C/nMSKquGGqAYERiWjDqXA
         jIZLQH83Vpix/gOpgvc/coBM+xPZKwJgPSVdOFdLt6TNEm0kASKFgFjUrvYESqW2XQB+
         8Le7K1ywNrVU54VX+Qya4eDYNW7Vlr6cGTIew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802878; x=1798407678;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=QXuUQ7etRzNu8ERsAFT30M94acKDI2q2MI/N2yyhmiou7u9dVKwNNlVex99hcngldn
         EogSJUmwjzltSkFcx1Oe+Biy9kt6Oj2E9p3J6wrKhvEYa9QjoLZ9a7LAxV9B5W3rzBbU
         OCATvT9YIzxhk0BXNd3nRbl+OGDwyFP/1adGNpXPkFTYavYxSKScikyfM9ZFSBEH4KLU
         6+I9D5leiz6fqKv1faBax9Vtt7tDpdkOqb3wtXWQEZWGm51EFhxd2ZW/X/pEkFe5eIR/
         +CYl+zChPFID4Haxud0Mew8r0qY0uY27kfhIJSjlQwnC/VmglS3nejL7tAXwGBzfyQFF
         umZQ==
X-Forwarded-Encrypted: i=1; AL+hErH8bA61vwlQt5C7+wPYkVe8w6ylyPa9vFKe0SSlD7BuyVS9sSLIdFqGJ9C0ZDwrq9XujWyQoEYUgIIr@lists.linux.dev
X-Gm-Message-State: AB4q+uGwh+NlBartuIgGmQqG1VQQgIIKsiccFNdI0wD6I+LkTc2IL7Qk
	HH95UWv1BhtazkDdsemC8IhEgS4qvWJNB4gGTci35gRS1cUyZhu9mJX3dvYoLOCGDfQ=
X-Gm-Gg: AZFdTZcAKfCjoQuh210S6WGBcME4Rhtu4MXNGBj2ojmLWY1peQgq2v06Z7WVd29KQyS
	lkaEHOgu1Gk6yoFW1OuaHa1uI0Pr4K4xjddd066JYNCk3XTt8zWdRxix85BDr9ybbMqeTl46K+2
	v5WYhQB70zxRm/bpirdPDdp/7OJMpXGFMBmL8Vp5PUOVoDZmotInbmeEFF21aXuXIF1c3KyeSzt
	Mh3/WdwWXmOHAw9i0aQlz0NzXgJgLT5/NW9czlD/4L9oqewhtnOtyiHFQZmWiHv5svUiEijqOGR
	F0wsuaPA7Saawu8XF9zWo3x8FM6F9lTA+MNGsFryKF50CmGSCGlmX5og/kJAU3WWXg6kooT6C3d
	yho+dpIWOGw6RtzTgn1hUM94LYQbSGEcxq8GLHVkr5xi3010LnH6TnCRxii5qfBSUU409iZGRO6
	PWEl20CAIHspLo7cIk84YuGTFvXSo/EUnWRP8PnLfkehGCrDeF9cOfL4K5tcFL9nrJFww82btag
	TQLzA7fudUaUhenyAwxwLqMRWUluUWX8+EBfi1IBeAbPjQGM8QZS/Vy+53v6Xt9MStxveOJHXHo
	FxQFRv/em5wBGKYVmV3xYvNzjyZCR2jnOrCpHkmnLDVNpSSARyhK3c7XeaG8DBRk8fVTxEL7EZ3
	v9yKJ5lH1fTvrUrptsaQr3ElY5CCx+afZt+k7AHWYQVCPDuRgVkH9++9wvO1OGUm8zP1uW8RCTx
	xFowSz4/IoeTzT/chAH79fKsXVuPMFk77a5iTrtVh25fSkk9PljnsA2xHd5CEzeRLxAiqpyQYSp
	U5CJK3SsKDkrymShUF+M9/KTIvlV3/eKszlmpTOSes=
X-Received: by 2002:a05:6000:41dd:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4eef68d0712mr8061585f8f.13.1797802877387;
        Sun, 20 Dec 2026 13:41:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12905420f8f.53.2026.12.20.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:14 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  27 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  56 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 kernel/liveupdate/Makefile                    |   6 +-
 kernel/liveupdate/kho_core.c                  |  34 +++
 kernel/liveupdate/kho_internal.h              |  10 +
 kernel/liveupdate/kho_sysfs.c                 |  70 +++++
 kernel/liveupdate/luo_core.c                  |   7 +
 kernel/liveupdate/luo_file.c                  |  16 +-
 kernel/liveupdate/luo_internal.h              |  42 +++
 kernel/liveupdate/luo_session.c               |   7 +
 kernel/liveupdate/luo_sysfs.c                 | 122 +++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 258 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 19 files changed, 682 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.56.1

