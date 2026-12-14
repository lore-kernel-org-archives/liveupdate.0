Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273030;
	b=H5VyTtZGGgE6e+KJLhg5eJ1f1b6efKl7AW9Xl7WnHgeE7IIAFus4XIhNL8IAJG5NGm9V
	 +hNTj+Zik/krBG2iq/ojDFV80NCLBeQ+okzg4KzDb0J0pipvNyv9EMnIX1KLr81ILJWDT
	 wmPXCuQBWWsKpL9+ENz0bNIqJD6RPogNp3mImuPuOzA7i+8kUZKNZAUe8ug+JySsogRP1
	 UcSQgmiPJOXYQFx0BKt6OXY+ojsrV/wVeQ0wLx54X4hdmYB2BWU/ieu63eqmb5+7C7NwE
	 rLodUe0iZRdHJs6EQa4Kz6qYgV9Zp0nZUsDRB2OTz/Tv6kMwCoeOWxm4NgIg7YCUUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
	b=QlLPfDN+KJTBZcDVqX1YEwNl73g7Wq6cY/r1U/I3C00fwvEiFvkt61Bq+YPxfjGy5CA1
	 wISxrcY5Op7IObBFIvmWhDl6dtTfnrTtfpmSRyzOpLE9+px9GXCPicQuVUe1hw2k1mnGN
	 yIVw/T496rFWyJwGLCQ9LP03pNWoILYPCJX8NheqJaA7ROtIhR8/GMjgO0rA2aKTFfLcr
	 Aa2NLY+KAoxwW8cN/IjnDCz4XOdHhynI69Oli30Qkp2rW/hSvStbqCHFcDaD6NwEzO+Zb
	 hjitB7Z1aPUKE1Hh7qAFSNjPQYJwKD3jeyng0JIKRQqE827CxSTXSwb87ioM0u+X1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cCY39axu;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E08606A327
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E08606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cCY39axu
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4e937c5bd4fso2752687b6e.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273029; x=1797877829; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=cCY39axu2AAB9YlZPTonqfMe0+taN6SSCN4iJaW6U5A1DjfKYxnZPPad9S31ePmT2B
         PaWf+ttTAKwQ421DEgyd3bWUrU7zA63aWOOD5Mb55bhJmYWZsBnHXsNsc+gFsqpOep43
         OarYWNhXOBHXhZBCp9HqT1guFMkXmg2MuDz+SRETKceViaVBnFVXoSjUNpf18/oHmpaT
         2Cha4a2cQAI2DzWgMJW+S9FXRB+byjlDXLFenl+R7ag+pye20adxn2TGvxw2McTt5I/O
         kiNRYSG9yxNC5uN8TllkX8Hy+/mV3a4ES9DugG7t/501pCaxlEoGW/p8P+QKvKgz3BrN
         EosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273029; x=1797877829;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=1a7ZUEep/JZvbF2rLLIWQojqB0+rOyGAg5dLW9iyd3D1x6V8MqMhKelw+kJDAmmaU0
         kV8tdHyQHv9Q3ahfSknIVNUrySErCv6SmhfcTM2F789X5uwjX/cxXBlxePTpBWrKaKck
         PTIP7Zh/qY11tWOE7fUo2M8s/siJDxcNLa1sAW/JjrKPQNFuuktmTKzz+RNhn2eewouf
         7PjsZWWJJzdGPANGgfmOCLZxDs8+xj/lGcIsfmyCDSXF4adNcms5v2N8KHI6p1YiEG0i
         kh1SMkhEGFHdzd8LnsGYjqFS5QcBT4qAlyzZnaTV6QCKwfc0qZEcXpNJfq5AuqhLi23J
         bmrA==
X-Forwarded-Encrypted: i=1; AL+hErH35Wm13AE+C2nge2Lztd/IqpiqjMsz4K6XpEE2ZbjK18Z78J9/IJFT5/OR7Ej26jXU6ULHLhL4QQfc@lists.linux.dev
X-Gm-Message-State: APuU4Z/RnFpd545+ZbCw9BBxzckOJFXfcLdCaqFaAq7RgCyvwwjxpjqd
	JRytT8RoNVaNic+NRkdnAweSQfBufCyJQAdnJ7fi0ejLeSTNekof5eX7djpaSIDTyWcgLt6nxN5
	MXboOZURSzL9d4Q==
X-Received: from oigu19-n1.prod.google.com ([2002:a05:6809:5d3:10b0:4bf:8346:d667])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1527:b0:57e:c958:59a0 with SMTP id 5614622812f47-57fedc7bc4amr7508854b6e.46.1797273027260;
 Mon, 14 Dec 2026 10:30:27 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:28 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-10-dmatlack@google.com>
Subject: [PATCH v2 09/18] selftests/liveupdate: Run tests in subdirectories
 from run-vmtests.sh
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..20e2bfb8f875 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.987.g2ec0ab4260-goog

