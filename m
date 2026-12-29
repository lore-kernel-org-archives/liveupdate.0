Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509181;
	b=ehtxEvgxQcTHkcNSDNIXm5vX1mS79pBwaQb5jQEYsac60yvq4UNVjt+7SN6WRaIuTM/m
	 +UJIbb/UkobLejDBwkjqfm4WK+J7L8lk/Ejcu9lNsyA1pl5/JzU0M7X1gAnVdhnaTlZ0c
	 On/bsQ95dKPiwFx3oSxkJjgs+jednysUsKAPP7DETwBOXNT9KDnpxHsh7apxafl/HTT1k
	 JxN+XBBDsDa0JM/iHKohLAbfoG/DskYkosJGx0R3JVLLBFIG+2jnkJaahiv78MWDXCOFN
	 DAQVPlVHDlH7YA7DapR2vwbFy6hjmMfPejVegOgTTmBwHc6JR5NW8VN/pdPXm6sao4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWOURjmOMf7bxAVylbbxjEsBwtYk9cyEn8tAqYgOlmc=;
	b=nVQrL2BU8/qVYKle0D+IMDLWT72XaTp3qOCF2sfwRNtTQ+KlWAtkxhHX1wB4flekvf3b
	 zLEHD5n4KsAi85bwedIXHrzL46v+au6vn4tdld2ACRRa99C2Zpqh4KyiyfTqspjxNCHlE
	 eP31ZmJf+y/KP6ShSs/eUWcwggJup8SEYC0JaVAyrThFN1Da5vxavSncX8mttusGbrfL+
	 J9+KgDpPPRFCxd3OQ8RmSo29sHTE5r6VEPKVtjpyUlbbNh8Zk6wG4uTVm5x6/5xoGgvaj
	 j68i8fQW841JXwHSxH79+fR23EKgwq2U2VGIHqwu3FiTc5P7mhfwQf0/pwYnm64z0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY9cjoxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17472606A31F
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 01:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY9cjoxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E287A1F000D9;
	Tue, 29 Dec 2026 01:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798509180;
	bh=VWOURjmOMf7bxAVylbbxjEsBwtYk9cyEn8tAqYgOlmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MY9cjoxdhnQKZWPnTAGYKK2V2H/i1M6GSboMrERhZy41MXwUsXo+mDU8lfMInTpOS
	 pvZKKHqcUj9LSgD4rtoxwm/3ZS/vHnIin6ypUpN2lkUGRZLCINT8tOsuiKq1R2t2ht
	 rSVmRqCwSUxC9JtaU9HUVgEZPGzC0aTkdTblE1TmbjaIhvgmdg5GBtoN5JCxSBNhjd
	 tBuYytqJe2qViyjOwmxqsnplvKg/k28SwihLUXkR6z4BqBE6yJC3+59rjVChkStH6p
	 pt5GhSBPk2s6aJ22vwc3grsyvtOobH6PBrcBGqM9dR70CcPHPaQ5NI6VP7R8UlV25P
	 DoTeLudujsofQ==
Message-ID: <sashiko-outbox-291066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/19] x86, sched, mm: Speed up CPU hotplug on large
 systems
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, artem.bityutskiy@linux.intel.com, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, dmatlack@google.com, graf@amazon.com, juri.lelli@redhat.com, kexec@lists.infradead.org, liveupdate@lists.linux.dev, luto@kernel.org, mingo@redhat.com, pbonzini@redhat.com, peterz@infradead.org, pratyush@kernel.org, rafael@kernel.org, seanjc@google.com, ssengar@linux.microsoft.com, tglx@kernel.org, tim.c.chen@linux.intel.com, tony.luck@intel.com, vincent.guittot@linaro.org, vinicius.gomes@intel.com
Cc: bsegall@google.com, dietmar.eggemann@arm.com, eddie.dong@intel.com, hpa@zytor.com, kprateek.nayak@amd.com, lenb@kernel.org, liam@infradead.org, mgorman@suse.de, mhocko@suse.com, mtosatti@redhat.com, riel@surriel.com, rostedt@goodmis.org, rppt@kernel.org, sheng@linux.intel.com, vbabka@kernel.org, vschneid@redhat.com
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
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
Date: Tue, 29 Dec 2026 01:52:58 +0000

Sashiko has reviewed this 19-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229013019.4014=
719-1-tatashin@kernel.org
