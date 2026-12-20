Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802903;
	b=XbnzBxK67XeT/rxqXr/1UkBaj6QS4wgv/amYcwIRaLQRtKnjUuYIeLbp/SgX3Zvv5PxF
	 v6Ma3yBLwsnJCoreb0POdlUmFaL+wNpDGovw0NzR+tk+7zYC1N+Wdz7S30M8l5tvw5/UW
	 cAihNMPppadDQtpbaUyrMoWu2N2UkHHczUDaH6//7ugwoaqyZ/KppyJUIfn/M9JcAJRvS
	 wY4s8f8PkXOo/Yj+xavSg+HGoCctykmfAf50fYOyQBQLhUywy9r95rR+S/Uz5cZKxtm/w
	 h7exNLvCOARod+0xN6iUkqvE33fi7aw4nnjVM+LHY25tEOoj9lUxJE+lfKNiP6y7RGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
	b=EPx3WvQ/FzJMyUsNf2bR+R1wx3S7wSRHd0wM8e/srKym0m5UjAvZ1Yj7/8RGTkqHwqLB
	 zLKrlliNDbtZ29/aj4HQgPP+zJAF/V08AXlZP5A/2z37yikjGpgPbAyYmB/31oX3LgOdl
	 dYuk8o+cOrcr1zGmZ4v4THg1xzsEe2Bsknf4CKLg1rm8S7jQWlRLLojp97/GncmSlfq26
	 38yJk+EKceAuxiTEfqJwSdQA1YIgsVr8yfcrDHEX9MLkUBIfqu0q4lJGAf0NA+hCOUVAB
	 tE9jAZt0exSB4hljMsbvAmjLuHLHag42mbukJkMsRMSSdFX2IKo4TJbW2etW/Q+eAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MhA7dTJZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D0D606A6A2
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D0D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MhA7dTJZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so25608845e9.3
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802902; x=1798407702; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=MhA7dTJZGO3lswJmT9+lCzUJhaIogb9+OSs2PFTo3c3ma9WCPjTK3s1zqFSmIZdp4k
         pXQB4vpGNvuPnHmd9NHEJoaOiSg+F+56Wtar0VoxAc7azshi5Cm+vg2TW35tX5Va7V33
         VqwXT8TlxvgM6b9y7xrXbqHfNoa2FFr3shzqk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802902; x=1798407702;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=zbgQSEphu9UQpNOcinIPZXZh2GXm3ypGBTv0S9hl5LrVP9XdYaHGxnYVHJVNL37N9+
         B3uAk7mxG0K9V4omW7YQo/aL/6WlRF/H1JTQX/slVPv6UmHIBz+08VHo5t8C7rQW3cpW
         6w5qingnOSoxes6YZNfGQsWvSUY8Ts40TdVN98GsWDRq3FJUCwKOOhZImqKC6/zZPv7M
         CHqvAKqgBaLd5CkzCLf+mpTfuRVC7o4fvyzfY4unaHcvFjDf5ZkwWE17N/WsJk8dJTXd
         TcAQQpDjz+mXwsMpfPiLmH02cMXz7Q4yi8ZFwLA8Vmd5FOj8pNQvlXNMqjnK7KvWoETM
         tT6g==
X-Forwarded-Encrypted: i=1; AL+hErHLvJKCJedN2504Nplp/Pkev6oJ2YuyO7RSAH8FIaz6ikpkPqT4F8uBUHX0wbILQh6RnR1aMEGYGIAL@lists.linux.dev
X-Gm-Message-State: AB4q+uGFYf/ffAnWukT0L7tNjP+E1NiS69EUriWLeCZAW/EhvaN2Ur5W
	TLZgHB9jgbU2sJD8oAWaKYyDbWdp0xo8BSqS7Y9iSf0W5ERDRkiUP2Beu11Kqg4lhw0=
X-Gm-Gg: AZFdTZfvd+2Qefz87fXIEBTCyu74dNn8wCNwnbdEyqlkXgb7W+hobPuMhmd7mHHAs9a
	FkrXUek5H2ua+IZcSumNP36gyHKlMknbEx1JRQ5d9SylTjp9QxN/dF9dJqbMm01PlLtub6TIxTr
	YdDSKb2Hn88bcJSdlwfLnMRnWzpmCZmQe0uOhghUkcPDg0fkwsa+yoK5srsKfuu+ubSkk+symhR
	14WK7qp9xC0G1AbLfSmrQeQ5GFLVbUqWLlD5vhIDxti4wpsSkk9oB+7T6M0AFAS9SBl0HBSKYfb
	DVjl1FEZg+X/LGZDJUo00yS/nNC4ulgTbA/t4LWmDToczSVeug2a3toDkA58+z6MQLLNBB21E/l
	7RU/oTvucGVFRg6EANQanL2osUEM5mJ9IlEFLM+9tcoi8SxEM5lQlZEkDv1pE3VNgT8kRwwTEBv
	i/dhds4Pj6+aG+HqrIl/7hei36xg/3wtS5HqDU5/BJYrgma2VtK446W9XQ41yG4CUYx1/O3Xh5A
	kISHu0h0rBlHlK8UAJmOnwBvCrWvuUdtznqUJogAGbpUWc7WT7K3ByMYCJ47Y5DP4j3QApZiabV
	jGv7O0h4pYKE1B75p1LdvpaucI9YLxFgvXArJXxb6PI+Iw32fbgZymseeShLxwhkdGAlf4cZ2Ah
	PxwbXCFHQJAUeZYYLE0nPiEHbumKSXx91kN0I9CdVQ08qkNZ1SROLFYSo4iOsBh+HQExqd+2zui
	xHGkC+eveVpG/c52a06+5QxppMBCkJWU76EVkBeHA0w55HQ7BFCFWxXHo3RzsuRKwuttI2LGLs4
	Or58wHl3yuyNlUitcg43SrrlTEYQP2LG99dZbpZ4EQ=
X-Received: by 2002:a05:600c:6748:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdb28b5f72mr79903435e9.28.1797802901930;
        Sun, 20 Dec 2026 13:41:41 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm9182259f8f.24.2026.12.20.13.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:40 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:38 -0800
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
Subject: [PATCH v3 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index c465a938ec99..003ae2221c53 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_luo(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_luo(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	read_sysfs(LUO_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_luo(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   LUO_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(LUO_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("incoming/sessions/count", 0);
 	expect_count("incoming/files/count", 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.56.1

