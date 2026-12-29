Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561228;
	b=jsKEUPXfxhNDPP+lDg5sLh7VQD5TUsEaEsPjOAlqh0bsG/On2JGpeYOZtWTVEDUQBR9r
	 znYnAGZL+hRRLcwDoyB4Ra8N7A9nuW/yFONTmxDNy9BnmxckBx4IUIR70Vdv1F40mf+8u
	 HbA7jTfuSmnO5TMDIl3B1rBkWjTRxUZKpnKtknP+d/WVyhCM+vhOsO5vcMcmmENlfiS6V
	 ihgvNPuTGQU/hhQz9sAWsIhO0kOXBerxHN2NvvmmO0cvMgKnR/3a4oKHFDULxUuewLSLo
	 rKJvQsJqZkMUupUCbeOz3/Kd0CjJUTW5hwlFAd002zpNdRBPUaOOHU9X1XxiuAajrGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
	b=qzEyD/C3ctz4DE5EMBDvtdlGF1SRE6WDk6UgSUS/xgwb3Q3dgpKhj0zXEka8srJsmNeP
	 RZ98ol842yeZNudGLnCGOCb7Oa1Nimq0EpI+DNY5akvLsmkwlGfJDcndBgmloKJVhVfB1
	 XCJMc2wNbwZSSLjLAn4drj9YLLenE8cRNKTf7hQ8VZwUNmR9vRJZWtMHfoEshfZ8Ue+cr
	 UljmbDC2WDSz8OIIgeNDQOXKbQVVMIMOrYp8GJ0XptNdP3P51GiDqkR71iAh2kBrPypx9
	 VUlU3Mn4auo8lef+5gH4T1S7loRuUrNEoTFth2nRDu9LId99cpK9mQQGAEQV16QQKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rNBLHHeh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F64C606B207
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 16:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F64C606B207
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rNBLHHeh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so12770295e9.2
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561225; x=1799166025; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=rNBLHHeheXzipkAN4blLSp5kDuPNcmBFOlBa3e925PbWcEgv/n9pFghB6RsSrTWel9
         mHkR8FmdVAg0Ip6KGblgPMeI9ZtRe2DkA9HVkwuWIJki8Hi8W+wsy7tsd56sX7qkcwno
         XCF6PKRWUBnymzXE58ZyXEyLOoHm6janJE0GM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561225; x=1799166025;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=txa7lr3VnjP6TLh/mQUqQpp54MK7K+6/kURGM2TW2rx5sKntTRlguNT9nSvPcyuCIM
         EvY49x/PYqCMUkr06lOf+cJIuK3izJwhYAhKQk/2rWxGIW5YP/pwxeyOXWDRdnTloQ2t
         F/A3bski+vEzW9mVh/S5RgCI+KtnkklnFvUQwxWzfN0JtCDc3+DvzvEVRdHLfe47WZqs
         vLglMPqrJLHe/BqY8zr4KZUiLPStSZo2NNWeVxahvo5CuVuxrQ/fLdyS/Ef9G0VFGyUa
         HTk1i2DZw6sqCS0Qd/qu6ytLml+TN6vbjzr+G6Gko9C17vylHjoB7YnOeNafO8LQWDTc
         BaNA==
X-Forwarded-Encrypted: i=1; AL+hErFuoUO2pJDwybdf3k3M5HBGqObDh1mdOc8tn6FYIua1Yg9qTHxJkdBOr5rYLbn8t0I8b8tWFOLtqxec@lists.linux.dev
X-Gm-Message-State: AB4q+uEHdSPuq+NEv4NTqJdF9trb+dl7j2yg5eeHLLWdnHKB2h1N/Ai+
	MrUrlwvWHVDJvg5Srxqnkck+yo7ui3s6KFu/bTGxC0lAFIAPpyKsukz4TjLMhpz4k0U=
X-Gm-Gg: AZFdTZd+32R37VZ0pXek32d+8AcuHOfoXdX639RHVFPSenbbFQst/vxdADeWp2s9gAz
	L6pPEDjO2swcNSV626bdYIUj7WK5zhsxpKEb0akzYr2z6jZEi0O/iPnpLTc12ErK4jY/jyCuAaV
	tf/cAnkg4p9U8GrNUgUYOcflhS7dq9sMj4YJ50k5SdmxW4Ts8arXxIMLy0UndN/XAOR25PQ4LA2
	Jp29ereMwwpeHn5/mvHUyLmLbTe9kVJaaeAMG3DSUyaYrTE0v1N1WRzItkdojSTQF+9LZX2W74z
	j5FY5HJLIFMalCUe5Gkh+ZnusBPP5zaJ9654FFvAhRYbEaZkvdD4trjIly8B3Nubno+u6sNXkcd
	2vfMzdplfALXsX8d3N9TGgCreV+aAMqwj/uISszCKtZbUX2eTM4RyVqpp4B2kOaykEEuu5d1XMK
	dCfWN2dmfz8S2uuQwQvvA3RWk0J/sMVcgCWP0vCcBTWD21d9E6dXRhe4TnBhpHNJ0Bv4wmLESth
	H4ZonBdsBbVAMeuwAkQacrtb6mnPy6dj8A2dw36SrFogOlvnhtd9B/7OolxXM6Xkj6Q17xh+6/k
	1IEwMrjwNURNuFx4Guk5+fYQ7Z7J9LFRQekV90K9D2xd3uDqfLFAKkdQAyatTGnTKQc3pJhCZRW
	9DDzfB1i9HuFMfwzmNZH3ke5byHloIYm33kFeJcTqrEee3qwvt8a+a0DPawcN8CIBlTq7uIkiBK
	u9zrjl8ls+YHqeQgcZyrZ1MZTYTs1H6Ci5Igc+AUoSIEFh7398lyM9/JZqlm0evdSRjO7vPf6IG
	a5/Ut/LeBEYGB08M/tkbza389fVIKqaiQE=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr289135845e9.16.1798561224785;
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm797094925e9.12.2026.12.29.08.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1798561164.git.chris@chrisdown.name>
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

v4:

- Count the sessions and files once at boot from the metadata handed over,
  so the counts are there before the first open (Pasha)
- Report a handover as failed when early_init_dt_check_kho() or add_kho()
  gives up on it before kho_populate() (Pasha)
- Set up the files from luo_late_startup() and kho_init() instead of
  separate initcalls, and only build them with CONFIG_SYSFS (Pasha)
- Rename struct luo_incoming_stats to struct luo_incoming (Mike)
- Count memory as preserved as soon as it is reserved (Pasha)
- Turn the states in the ABI files into lists to fix the htmldocs errors
  (Pasha, kernel test robot)
- Clarify in the ABI files what "revived" means and what the counters and
  sizes include (Pasha)
- Skip the selftest when LUO or sysfs is unavailable, and also check the
  counts before the first open, a repeated retrieve and an unknown token
  (Pasha)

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

v3: https://lore.kernel.org/r/cover.1797802756.git.chris@chrisdown.name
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

 Documentation/ABI/testing/sysfs-kernel-kho    |  31 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  57 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 arch/x86/kernel/setup.c                       |   1 +
 drivers/of/fdt.c                              |   4 +-
 include/linux/kexec_handover.h                |   3 +
 kernel/liveupdate/Makefile                    |   3 +
 kernel/liveupdate/kho_core.c                  |  44 +++
 kernel/liveupdate/kho_internal.h              |  16 +
 kernel/liveupdate/kho_sysfs.c                 |  65 ++++
 kernel/liveupdate/luo_core.c                  |  16 +-
 kernel/liveupdate/luo_file.c                  |  17 +-
 kernel/liveupdate/luo_internal.h              |  49 +++
 kernel/liveupdate/luo_session.c               |  11 +
 kernel/liveupdate/luo_sysfs.c                 | 131 ++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 306 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 22 files changed, 780 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0

