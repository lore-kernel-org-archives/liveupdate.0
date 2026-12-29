Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561270;
	b=TduBPUUHj4zLSsv1tI79/saM4T1E/bWSYnnxHDhE2dcG2vvnpO4yx4qpSbZkd3VbQDMW
	 iJIRqTsqwS7Eh+GwtRjPqd0ZZePJTldKCR+0vTVVEZttONOXsgUwOiOrQlQmTNB0+NhLw
	 rXX4x//Nq4Fq4XWy9lz3gUZ2ipEOLAx/28mYtZWnHYGOGpv8eBe1jjm1q1F0awzFMRs5n
	 HzD92NMEFgUT8iKCED+5vmeCFeBHjZ+DmnWMPRqJnn8xzv9kgc+JFtsbvEuwapfXhvK6D
	 W5Q4qrguqxNhtVJuIwXaPafjVJqyGRFNGd0PMVG8BZXhOvJo19C3geqDs2+vy4FuHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
	b=TfFTID/fmNmoj2ZARG2GX7JwEi/hSPyyeHOHAWFqPsPKUzwCGuyPgYMnze8iE/i92xp7
	 1GbQ5PQDtxnGxp7CUjyVDzdQRB3qcz9fngLOw+f3WrMu5ggxaE4sjUyHPxHJWnLG8JBPN
	 wL7mc/7V+2tX+Q1k2wJW3ge30VDxpqWaU5NE8Csht4BQWNUJ4gYvs4yRp1qMlLrnzh5r5
	 dcdtcrnkaj6jQa9ADNH9V8OxO0q4dFjn6EpaGQr9otk47ziL8p4jUFCiFzCfHkGKJdeWm
	 A3NHtbWc+M0S05h3DVgWiFJ8LJzN7xm3GS88l++FwzxuicX2jSgpJGa8KxWc8hkqUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XfHCa0AU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7924B606D666
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7924B606D666
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XfHCa0AU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so50172925e9.1
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 08:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561268; x=1799166068; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=XfHCa0AUxUSDkWZmMzNDeM2C2NM84rKT+wd1yYkShTrDsZZfkBh+XR+E5/IFfGcbmy
         7UtlrlVxRSchDM05J8y1QdXcLioBJHqg3N+Tzhp32p8agWMPHnT8TO5XXreHwQuNG5+j
         7z9zQaf2nQsOpbrxHA1oqx9A5lzMYf8sN6wT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561268; x=1799166068;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=gu97OnxwZCdtEAblrpBT/b+9GKyEWc3gvbyWl6endOpDY6A+pD7zXh6e68QMD4N7So
         1YCONagsR9qsR28bOFf14U+a2KYr5rLerZAm00aQD8rLTcjKe9tZREvdqLSu9jaAuOKq
         +hGERwqinxxAPxDQSjKvh0A8INTF7/S1ptX/fCeCEpbiNsOoZZP3G6ZEpsCupJZCP4QC
         YjF0AHw351VQe/X41JYDS/Che3xDAk1B0yHbuJVdKNZse7M7ySM1RJ89gMeNEwMjOAf1
         Qxg1HA5qmlHvla5T8dW3y56Y+cuiPuvv2cQiBVEVqta1/RDrgvRTdgkIYvIPnRPJv+Tf
         PzsA==
X-Forwarded-Encrypted: i=1; AL+hErHae9f5m0q1r/QC72xvRns7jTe0Kxya9lIjG9xQF5FOHJddcpQziZJ4ohHbSiiQ/DunVo9PwaEb2T4E@lists.linux.dev
X-Gm-Message-State: AB4q+uEMiCmzzVIuF71a76WSMiad5QPYAku8pxnULdQ/YEBXrMaf4n1/
	6unLT5pM33l0mDOkzgoWsoLHkXVD72Gi8CogwzuJ7QcCfd07mzjLm5x+CA+it7Xaq30=
X-Gm-Gg: AZFdTZfoU59ej4zG40uZKQAYBp3aSqZNAumhnqFv1bj6WUMwHdvMEw7HIN3SUVlkcr1
	MSSwUncyQksxNjiDovTXY7h7l+H8xK4z4WpgThvOPdSHuGt2b1kxZyOxitKilAujpf7nPrcB8FP
	6h4XEFQrPvLhxNJXJJDryPkuyYys6qoPyKI5SfMOAJ5yWzFP5p1VF9VvQqZp3Q3LaJwCybUu3Dd
	+eP38k8mL/n3GqfQ9+PhzsWtXGTPWawpetADTsS2IlTj3oqLUcUgfS4yAgOMOcUyUutSRjB4uTB
	YzINXPDBJpsAteA7MUiIsrrE8rZf2XXWkkxtfDILvqtVyVJwC3uC40kdvitxWbv5JktXoX6kUhz
	qcriLsQSUlOmocW2YiRPtYF8IeYhFymbP+a9p+czMfnRAGk0H0wcvRL4tGdfySuotGu6332OXTJ
	QiDytdk1ZlThaH22CqadCyYoFB9gdwyZ7c5mkW9WCyoxeVzbAIXn9DjEoCIiCVnSpHopOG0+6it
	J3k+M4sl5kVMLtsPmB1TxP3svJPoB+EJ8kG6u5+bfrCTAnGwmw/G/WNmDvBNymvqRnXKA+jmVy7
	zNU7cUjPipfRjNYVZihFYNKyzpA0w+XQc9TiegNq3DsZvHVJDHEpVZI8RdsAa4Iv4w5xDPq7AJP
	M4zTDfHabC9anRuHgaKNYb8jOxzMpUilWUv0JuvcxjUH0nAkKeKJzUBIbyLvovYfEDwiHKL12Z2
	moXy4W9ESuU1pMjWn8sL0B0DGIm3uCs1t4nOa8BRnW3PHAKFxBlLaYq2kKGkebk1n1XPOIWuQG4
	/Pz7vNxCTZW
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr417143155e9.19.1798561267773;
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm580215715e9.13.2026.12.29.08.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:58 +0000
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
Subject: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index 4c23ad0c140d..8e6ca20448b8 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -34,13 +35,13 @@ static struct {
 	unsigned long long files;
 } before_open;
 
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
@@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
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
@@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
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
@@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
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
 static void expect_counts(unsigned long long retrieved,
 			  unsigned long long dropped)
 {
@@ -118,8 +150,8 @@ static void read_before_open(void)
 	}
 
 	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
-	before_open.sessions = read_number("incoming/sessions/count");
-	before_open.files = read_number("incoming/files/count");
+	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
+	before_open.files = read_number(LUO_DIR, "incoming/files/count");
 }
 
 static void expect_before_open(const char *state, unsigned long long sessions,
@@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
 
 	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
 	expect_before_open("none", 0, 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, err, mfd, stage;
+	int claimed_fd, unclaimed_fd, err, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_before_open("pending", 3, 4);
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
@@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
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
2.98.0

