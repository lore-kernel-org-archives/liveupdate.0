Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622758;
	b=Cuya87BbUITsJlkJl9pT7Z/KO7SU+B567BfUEAUzkQplCDFbP1S6bv9W/P8KjEJIrxIb
	 9TGxJ0WyxNn9g5N5QtiN5zUWwWEqiszcyBzSay/aK+Ro0cmpxZMiSxPbEAb9DkRBzQmoO
	 /Tdy35TiVuGMrasobEPyPSSkU+QH4Hn1zXHMDw9P3OHPnH8ZQ1OOTCshOiupHZQm85k43
	 N20xUwBWUbw4SabxNf1I8b8D85oE10Yj3Lxyd5CsIZP1yTqU9UwIjZU6UPEitm18YxbAV
	 arBYmVeKlcTFA5mm4mXtD+fGP5AuBJAojyPgzFeo5YnVcSHYEvL2scAvKIiESagIlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622758;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=SYVcWeB9OYeAF+Sj9u8tpSSCJwifAmoL8QO8/1OjoC90xct+Po89SsQwAglmqJbsq2co
	 l1hojMVibKgBysUWyj8/tGbyHWnFOCL4X0EUtaEHkiHYBGRF8xYvG4Z6XixuHK4HyUzLX
	 /JJsI2ujYEUWLigZYKIBppVJ1zJBzq0rzc3XtNXbdsACZiitoPdNkSVeBIhV5b8f5BWMk
	 IS3TBYlwWksqh1KlhXmufREQVz8ExrNGTmTJu5iIDcI4DVEVbGIrSol/4953o6Itq/Snv
	 cpFJFdtxkSoYRdr/OBZglInHqc6QzyUbwMyZknMvK5gGAkX5h8/MjY7U3nS8YyB9Xqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WMOmyxlB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E889606A68B
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 09:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E889606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WMOmyxlB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622757;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=WMOmyxlBotkrxaurBwL3pY2d9/+Ex3MRPSHkqPInHoXSn3a4O5Q8FWQ06BrFlsjhnszSgd
	/lGvUmWQlaT2iGrwosjAq+Kdy7XfKFx7a6baeBV7a5YrIwYpMpIsHPLzEIqhNZCWw/30X7
	JT+9+Cy+ltmIa0Xcq9Y2A273z5Ijh3A=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-54-CRjXtY9zN9eIUKbxfHgOAg-1; Wed, 30 Dec 2026 09:25:55 +0000
X-MC-Unique: CRjXtY9zN9eIUKbxfHgOAg-1
X-Mimecast-MFC-AGG-ID: CRjXtY9zN9eIUKbxfHgOAg_1798622754
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2276936b2so3606061b3a.0
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 01:25:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622754; x=1799227554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
        b=asiQX6B18+mfbhqHejdKYMkMO7C2tYmb2p4pp180otHWT3mWpiGco3NR5Jh7Mgox+X
         xqAahRfXWHpoPMLd1YHBUOInfKpErlOjVSdRNM+kRc5klURBg9PPid54DOcQs55uDcMp
         gx0iNW3yc1k6gVnupHqM3KDj2b69C3O5dY1C0psOsSBMIaJNjAwEfKt8heohBjOCiKVq
         8dQTo2Zm5W1NVbPFvbdnXQODcPwjmVY0Wu3arFUdGHap8Jm0LWjch3gppEWqqX61rREa
         xSriqiVvGWMCkAmLplXEc8Cy2kBcIhwYJfMikN73ehdd5AW7GT5bGHVItPpWsVyWLFok
         Md6w==
X-Forwarded-Encrypted: i=1; AL+hErE3bsbYBdh24z73aYSD0hIuxFVAhtdRUk0Vy4tPZ1XgrpFNjLr9m1E9uKo4C0dq5zCbuhsHlQ8+r2/l@lists.linux.dev
X-Gm-Message-State: AB4q+uGYpMmlqMkMymC3F8DF6aOH2luas9hovETpzCpCH8ryFVF2JI4Y
	1UgURvVcJ33bLrmefipisEA1XLJBrjx5/Bfi6aTyH8pqrZrtUb3VXLTq9SvyH/z1wx6kQ2VcyIt
	hqKjAGETsszV/so6MEpqdT7Fvu505zS4mDgLktBwsmU2zeCYG+yocfwPvfItFjSY=
X-Gm-Gg: AZFdTZfxHnUFWRnZMg+/Vdhfr68Ld3GKA9upLEc4uDcxdz7DS1uUyEqk4uNsB5Jm4x3
	127lGQoAe2kO+0A2iWibIgMY/YAf7upzvIAwfLO/moM+gZXdZxlh8SdwZQwC6ns1UBD7FSlFG9J
	YR59wFIGjD7ZrMxr5R3X7QfHA1tLP0CA2fP1gwAmDIjHWco4A/qh69Sf0KE/T5Wu+1hTJoa9VO3
	gf8k0rSycUEWYcTki6JsNcQ0ubusdwcY53r0l+na2U7pgeAIsG7Uo3JpbxaDpyiKRUkZYNF8tzh
	dGUcJKylO4YWG5zksTVDwMMlYbuI5ifkQlQ5q1P9NGBAsxMeU0zvfmWKbVDwgLFbQTajuQY5M86
	FeJ4jctCyCXQzb5ugtEFQf0iQmtTKJps8mDRjlc0xT5SY7hkuaEkywIJyvEvYmvBtJGGHXi3qlb
	zMHoCv3lssITtXQ5Ar7nINS4Eq4Evng0Fit+r4sn+zKlFwZ6P/5XwKZ/U=
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572899b3a.33.1798622754262;
        Wed, 30 Dec 2026 01:25:54 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572887b3a.33.1798622753770;
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm23818708b3a.50.2026.12.30.01.25.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Message-ID: <f4d1b9f8-cbb5-42d4-9444-4fb8f51de998@redhat.com>
Date: Wed, 30 Dec 2026 14:55:43 +0530
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pKumouDK0fgwG7OYx37wxdmGut-yW_MVyT0vrnCCk74_1798622754
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
>  1 file changed, 69 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> index 4c23ad0c140d..8e6ca20448b8 100644
> --- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -10,6 +10,7 @@
>  #include <libliveupdate.h>
>  
>  #define LUO_DIR "/sys/kernel/liveupdate/"
> +#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
>  
>  #define SESSION_CLAIMED "stats-claimed"
>  #define SESSION_UNCLAIMED "stats-unclaimed"
> @@ -34,13 +35,13 @@ static struct {
>  	unsigned long long files;
>  } before_open;
>  
> -static void read_luo(const char *name, char *buf, size_t len)
> +static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
>  {
>  	char path[128];
>  	ssize_t n;
>  	int fd;
>  
> -	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	snprintf(path, sizeof(path), "%s%s", dir, name);
>  	fd = open(path, O_RDONLY);
>  	if (fd < 0)
>  		fail_exit("open %s", path);
> @@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
>  		buf[n - 1] = '\0';
>  }
>  
> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	read_sysfs(LUO_DIR, name, buf, len);
> +}
> +
>  static void expect_state(const char *state, const char *expected)
>  {
>  	if (strcmp(state, expected))
> @@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
>  				   expected);
>  }
>  
> -static unsigned long long read_number(const char *name)
> +static unsigned long long read_number(const char *dir, const char *name)
>  {
>  	unsigned long long val = 0;
>  	char buf[32];
>  	char *p;
>  
> -	read_luo(name, buf, sizeof(buf));
> +	read_sysfs(dir, name, buf, sizeof(buf));
>  	for (p = buf; *p >= '0' && *p <= '9'; p++) {
>  		if (val > (ULLONG_MAX - (*p - '0')) / 10)
>  			break;
> @@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
>  	}
>  	if (p == buf || *p)
>  		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
> -				   LUO_DIR, name, buf);
> +				   dir, name, buf);
>  	return val;
>  }
>  
>  static void expect_count(const char *name, unsigned long long expected)
>  {
> -	unsigned long long val = read_number(name);
> +	unsigned long long val = read_number(LUO_DIR, name);
>  
>  	if (val != expected)
>  		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
>  				   expected);
>  }
>  
> +static void expect_kho_state(const char *expected)
> +{
> +	char state[16];
> +
> +	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
> +	if (strcmp(state, expected))
> +		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
> +				   state, expected);
> +}
> +
> +static unsigned long long kho_size(const char *name)
> +{
> +	return read_number(KHO_INCOMING_DIR, name);
> +}
> +
> +static unsigned long long expect_more_restored(unsigned long long prev)
> +{
> +	unsigned long long restored = kho_size("restored_size");
> +
> +	if (restored < prev + getpagesize() ||
> +	    restored > kho_size("preserved_size"))
> +		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
> +				   prev, restored);
> +	return restored;
> +}
> +
>  static void expect_counts(unsigned long long retrieved,
>  			  unsigned long long dropped)
>  {
> @@ -118,8 +150,8 @@ static void read_before_open(void)
>  	}
>  
>  	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
> -	before_open.sessions = read_number("incoming/sessions/count");
> -	before_open.files = read_number("incoming/files/count");
> +	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
> +	before_open.files = read_number(LUO_DIR, "incoming/files/count");
>  }
>  
>  static void expect_before_open(const char *state, unsigned long long sessions,
> @@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
>  
>  	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
>  	expect_before_open("none", 0, 0);
> +	expect_count("incoming/liveupdate_num", 0);
> +	expect_kho_state("none");
> +	if (kho_size("preserved_size") || kho_size("restored_size"))
> +		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
>  
>  	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
>  
> @@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
>  
>  static void run_stage_2(int luo_fd, int state_session_fd)
>  {
> -	int claimed_fd, err, mfd, stage;
> +	int claimed_fd, unclaimed_fd, err, mfd, stage;
> +	unsigned long long restored;
>  
>  	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
>  	expect_before_open("pending", 3, 4);
>  	expect_counts(0, 0);
> +	expect_count("incoming/liveupdate_num", 1);
> +	expect_kho_state("revived");
> +	if (!kho_size("preserved_size"))
> +		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
>  
>  	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
>  	if (stage != 2)
> @@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	if (claimed_fd < 0)
>  		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
>  
> +	restored = kho_size("restored_size");
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
>  	if (mfd < 0)
> @@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  			  MFD_RETRIEVED_TOKEN);
>  	close(mfd);
>  	expect_counts(2, 0);
> +	restored = expect_more_restored(restored);
>  
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
> @@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	close(claimed_fd);
>  
>  	expect_counts(2, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
>  	if (luo_session_finish(state_session_fd) < 0)
> @@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  
>  	/* Finishing the state session must not drop anything. */
>  	expect_counts(2, 1);
> +	restored = kho_size("restored_size");
> +
> +	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
> +		       SESSION_UNCLAIMED);
> +	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
> +	if (unclaimed_fd < 0)
> +		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
> +	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
> +				       MFD_UNCLAIMED_DATA);
> +	if (mfd < 0)
> +		fail_exit("restore_and_verify_memfd for token %#x",
> +			  MFD_UNCLAIMED_TOKEN);
> +	close(mfd);
> +	close(unclaimed_fd);
> +	expect_counts(3, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
>  }

-- 
Regards,
Mukesh Pilaniya

