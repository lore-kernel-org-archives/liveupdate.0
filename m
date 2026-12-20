Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802891;
	b=cviteb5t4B0ts2xNU9gFPnUCpETwtqqPWh6ch64VRM+7fMGFN1dxYL76dm0OCX89cNie
	 NCgLiB82WAmhRHtKQEUBz+eXS6LcM1LLvw1c89n/zOVqjYypGELw6LzyHjTwGJZRLmYwp
	 FJkcwJ/MZ2tZA0ZqtqslKOx3FaPwHOThlHow/oqmGnlzXu6B0FC0hiLMve4txbErLy8s3
	 Wws0qTtyv9e/+LbK4ZpAFcNPEF5YAW+DrqhC2FFPICSnEGeaVHFcnjC4aof4gPYe1fQCg
	 sqtODwp6oPsv23xNSmtZ620Bbijly5CbI2+wstEj0VKY+z+OsQS7WKFQVyaGA8E24Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
	b=n9CeTasjyiIcNp/In4+2+kZXNR9xz4WY0ItPBw0yrZ2cFVwFFfThMLvXC34NPlrMhKOa
	 fhV+xnCkO12FC66E34Bpj91xhh90/iBZsQQlE99WONYr8Sm4hX54wTxXn22Tniw0KFu7o
	 1nxQz7kXBz/+bQo6lE4z7cmk3SlRj4MC+879HP3Hxaz2OH6xMYlt22o50QqjXmsTK2dWn
	 CKjcqNSygpc9v0bZn99d2PeFmnS9m7WE90DfrduQxsqk8HqE90lT3rvxTGhZe2P4iGiFX
	 IGC11Gv7oY9ruoWulB82x+W2G/TmqM75b/uCqckggVy8U7ov69leZCcZpQe8N2mqiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MiKNkfmU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7622B606A32F
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7622B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MiKNkfmU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so28124865e9.0
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802890; x=1798407690; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
        b=MiKNkfmUWHr9d0LvKHT4pnevJVC+EPEdjh7qqhA0vBVPyHPtWbXhpdsKioIckegPKh
         Rz0vXsyseJY+Hyi5fx1yxK/jHWSThEM4gr1vz3/fOLvNS/OdOch/kwwdsjEEzpgXe3lK
         6T4QMdj9//0Vy8v61ikhLxP3tmSopCJIteK6A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802890; x=1798407690;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
        b=D+lz54CRzAKVun91/CCU0faUD97dDAZMZORO82vs1HtlVwKEbPe3Bs8e3j3dXLo6ie
         9L/DMCo7Y1FhEO9tHvrU98Jgkaqlmz95z2K0riO+FyuSqn9FeCpOGz2dHD4j9n7UWbe1
         prkAHoWp6HFMLsMnEzLE+dFP4Jse/vZFaBvlY3Wy0Kp6NcqDl/zfVPrVTGg59pBD4DAo
         ZOCbN1pLahX1rNOkZCTPNTEzYkcJy2AKqnDpxN1cZpNGLkFN3XU+D24/5sibRf4WNeCR
         4VuhW4njqaQZ5QALwj6/+Tyc0rgVwqAwZLAsKn6fgSGZOiMXezKW4b574s4eE4p/xP8I
         8+nw==
X-Forwarded-Encrypted: i=1; AL+hErED1B2TVYdzAuxI61rpwmcwMJTIz0dp8M1xB/3msWJIqWPjZk5jzSTwO7lRNykxaEVINW0a6CTqTJv6@lists.linux.dev
X-Gm-Message-State: AB4q+uEgUmchdntH5ANIEeFGoaS+rYbvVpRT63mFICxreJErHCQODGwt
	aYT0ZSfiis2wOKueaVuwxM6mmwaZG6wO9ZfGC5Kw2XdfscDeJdT9bVPgcwnFmPd/jgU=
X-Gm-Gg: AZFdTZfKgIl0/C/qKcJQ9voLnEZNRp2CWm8kASLF7x4ALOInPEzWzp1JLfoX0+o/VHm
	vvokdaSZNOtAp35EJ//zuiH8VNoRtfSGnSLQ39+E2EQfRS6fZOOOBe1NdI4zfq7g/kW/7bffw51
	luYCgfRAEe8baZsTkCWRY3F0n/kFDuET+j6KEmZT3it1EBlykb1d2KfmygZVnYt4dvvWmNN38/D
	wVqLYKDuSQrOAieue7rVU1u3bXI4AgUy2fccI3HexvZf7KK8R6+LlbijHYRcjNlQSeDPxLG+o1T
	v1a+B5fNPRXtuHrDpdEoAw1PmXH/hM52Sah7iZkZFaFANfD2YVpF6qjE5ERFv7lXBMtHkIzub9y
	nWOI4WuSPHr4JBRlRwqarL9Kh0YEPOlHJ3SAwok+NajcJNM7+MM68Gm0GT4uNeEOJPVk4gIGWXB
	ghSruz6WiVXQI9LU6LvoNVog5zOaemcMMfqxzJyDwjqJsp34rxcd4DJD6qtLpUGLMxrQJVM/Qzg
	ms8ZQgE6V5Qr8LHDhjP7+WpClOzs92LCpxqTvIeaXNaZr1w79CH61vitLr7cORdKLMWfOr/fcNE
	1hNyhjQeSTcg7hd3Q5aGiJY/wHlnL5ERVdRX/C1O9oIK1VcLrp5sfdwtPQQ/cR9EsfGSFUB1BFM
	yrtBc44GydU5JzVh02Sp+Cb6+OH478rA16UIxz+ISfjK6071YJLZtxtToSoI6Yr4EKzEKwvHrym
	Pr0BJr2cCuSNP298jR7E9BK5lAVq6T6Lsw/uaxeHSVl8u1TLoMYoxfRXA8l/Xj8tJuoyUaVNDd3
	qdmpnUWSl+V9NwqcMEHrWOIJTzhC4MIblVVXndPtnY9ljRmKwmBr5umR7XlRMC7
X-Received: by 2002:a05:600c:8508:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdb28d6774mr74026145e9.28.1797802889860;
        Sun, 20 Dec 2026 13:41:29 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm108785945e9.15.2026.12.20.13.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:27 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:25 -0800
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
Subject: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file accounting
 across kexec
Message-ID: <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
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

Check that each retrieve is counted while the session is still open.
Finishing the session should count its unretrieved file as dropped,
while a file in an unclaimed session should still be held.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 198 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 5 files changed, 207 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..78a4419ff610 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -2,6 +2,7 @@
 
 TEST_GEN_PROGS += liveupdate
 
+TEST_GEN_PROGS_EXTENDED += luo_handover_stats
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
 TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..31bd8f0ec3a9 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -37,6 +37,11 @@ static int mount_filesystems(void)
 		return -1;
 	}
 
+	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0) {
+		fprintf(stderr, "INIT: Failed to mount sysfs\n");
+		return -1;
+	}
+
 	return 0;
 }
 
diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
new file mode 100644
index 000000000000..c465a938ec99
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -0,0 +1,198 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <libliveupdate.h>
+
+#define LUO_DIR "/sys/kernel/liveupdate/"
+
+#define SESSION_CLAIMED "stats-claimed"
+#define SESSION_UNCLAIMED "stats-unclaimed"
+
+#define MFD_RETRIEVED_TOKEN 0x51
+#define MFD_DROPPED_TOKEN 0x52
+#define MFD_UNCLAIMED_TOKEN 0x53
+
+#define MFD_RETRIEVED_DATA "retrieved before finish"
+#define MFD_DROPPED_DATA "never retrieved"
+#define MFD_UNCLAIMED_DATA "session never retrieved"
+
+#define STATE_SESSION_NAME "handover_stats_state"
+#define STATE_MEMFD_TOKEN 997
+
+/* The first open starts deserialization. */
+static char state_before_open[16];
+
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		fail_exit("open %s", path);
+
+	n = read(fd, buf, len - 1);
+	if (n < 0)
+		fail_exit("read %s", path);
+	close(fd);
+
+	/* A full buffer could hide the rest of a malformed value */
+	if ((size_t)n == len - 1)
+		ksft_exit_fail_msg("%s is longer than %zu bytes\n", path,
+				   len - 2);
+
+	buf[n] = '\0';
+	if (n > 0 && buf[n - 1] == '\n')
+		buf[n - 1] = '\0';
+}
+
+static void expect_state(const char *state, const char *expected)
+{
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("state is '%s', expected '%s'\n", state,
+				   expected);
+}
+
+static unsigned long long read_number(const char *name)
+{
+	unsigned long long val = 0;
+	char buf[32];
+	char *p;
+
+	read_luo(name, buf, sizeof(buf));
+	for (p = buf; *p >= '0' && *p <= '9'; p++) {
+		if (val > (ULLONG_MAX - (*p - '0')) / 10)
+			break;
+		val = val * 10 + (*p - '0');
+	}
+	if (p == buf || *p)
+		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
+				   LUO_DIR, name, buf);
+	return val;
+}
+
+static void expect_count(const char *name, unsigned long long expected)
+{
+	unsigned long long val = read_number(name);
+
+	if (val != expected)
+		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
+				   expected);
+}
+
+static void expect_counts(long retrieved, long dropped)
+{
+	char state[16];
+
+	read_luo("incoming/state", state, sizeof(state));
+	expect_state(state, "deserialized");
+
+	/* Three sessions, including the one carrying the test stage. */
+	expect_count("incoming/sessions/count", 3);
+	expect_count("incoming/files/count", 4);
+	expect_count("incoming/files/retrieved", retrieved);
+	expect_count("incoming/files/failed", 0);
+	expect_count("incoming/files/dropped", dropped);
+}
+
+static void run_stage_1(int luo_fd)
+{
+	int claimed_fd, unclaimed_fd;
+
+	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
+	expect_state(state_before_open, "none");
+	expect_count("incoming/sessions/count", 0);
+	expect_count("incoming/files/count", 0);
+
+	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
+
+	ksft_print_msg("[STAGE 1] Preserving two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_create_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_CLAIMED);
+	if (create_and_preserve_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				      MFD_RETRIEVED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	if (create_and_preserve_memfd(claimed_fd, MFD_DROPPED_TOKEN,
+				      MFD_DROPPED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_DROPPED_TOKEN);
+
+	ksft_print_msg("[STAGE 1] Preserving one memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_create_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_UNCLAIMED);
+	if (create_and_preserve_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				      MFD_UNCLAIMED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+static void run_stage_2(int luo_fd, int state_session_fd)
+{
+	int claimed_fd, mfd, stage;
+
+	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
+	expect_state(state_before_open, "pending");
+	expect_counts(0, 0);
+
+	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
+	if (stage != 2)
+		fail_exit("Expected stage 2, but state file contains %d", stage);
+
+	/* The retrieve must count before the session finishes. */
+	expect_counts(1, 0);
+
+	ksft_print_msg("[STAGE 2] Retrieving one of the two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_retrieve_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
+
+	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				       MFD_RETRIEVED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	close(mfd);
+	expect_counts(2, 0);
+
+	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
+	if (luo_session_finish(claimed_fd) < 0)
+		fail_exit("luo_session_finish for '%s'", SESSION_CLAIMED);
+	close(claimed_fd);
+
+	expect_counts(2, 1);
+
+	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	/* Finishing the state session must not drop anything. */
+	expect_counts(2, 1);
+
+	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
+}
+
+int main(int argc, char *argv[])
+{
+	read_luo("incoming/state", state_before_open, sizeof(state_before_open));
+
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..4f99a8160c85 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -16,6 +16,7 @@ failed=0
 skipped=0
 
 TEST_NAMES=(
+	"luo_handover_stats"
 	"luo_kexec_simple"
 	"luo_multi_session"
 	"luo_stress_files"
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..eaab277eb978 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -150,6 +150,7 @@ function mkinitrd() {
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
@@ -162,6 +163,7 @@ EOF
 	cat > "$workspace_dir/cpio_list" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
-- 
2.56.1

