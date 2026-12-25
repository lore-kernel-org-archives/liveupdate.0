Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225405;
	b=jBxkrJgKMp0ax35sihSMQpN5kuaaHcD4dkpPzZ6STmOQEU/1cB64LAIStceeNSxzqbi5
	 FTzyOTLcxCJP6n1S0HHEkQuJp4xKsR4nbHZuMVyJTgOcE00/GZINBF/D8xoqTliEP89UZ
	 fxFGP7M3sYKNslfPfrwhijAOHKcg1UyuH6CcsxVCfg3Teoi0wkx9GzlyiJaKCkGZfSTiX
	 eipdp1NUfhz1Dphp+IZCGKsBCj3pNiOfVpit1y/BalrFFMZTsaC8FTu6tcDTHu40w1cmI
	 XbFVSIvyVG/n5uHAH4Ggj6/PDY8ukIUKWXQN7MG4d5LbbvRVMGwcpwCtuft/n/PdAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
	b=W1qbWK8EtEKegZv7082KM+vYdaYgkAwPntM+2OgEQV5E4dWSEAurJ010rUdUuPw6NrjY
	 UTD9AgRcnXb/yg5kY7w0K91U5T5zbvDBvI51tKVD1+K9wUt3gir96Ra4x0syVdPwhlruV
	 qQ1uKBXK4HaqI1D9J0SNPS4b7KAdYfMabN+amFzNz4EjDoV4ClOhJjIf4L9oNBtJuJdD+
	 3UHFGM6eX4y5KTcgel3FekxgGVmUJFHnm7tlXUBwIbWfUm+PiicuGjQ5QE9XRonfLJPJs
	 kGYsKwxZ8jF2VTj86kCq1iVbpwQpDVMxgFQ3UJ2cf2OdCCgI/ycz8of6lr7aeMtBmFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cKE5r0jk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9885606A31F
	for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 19:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9885606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cKE5r0jk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so29823805e9.2
        for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 11:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225403; x=1798830203; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=cKE5r0jkXZbMspUzOaBkmfuLMvYJMxafV5e1fote+mxs5Fp0EAzn+wFM7t4Td2nn+F
         sPSjgRdQJZGKSFZKKhsTu/1VnmhwLF3QEkgj4d2nNFqjAaaQr3uv2PpcJpX50takOOuy
         Y6qrpNaXHeExmebDpZ0ZFabfTQySaQ0NoSb0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225403; x=1798830203;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+S+lqPx5JmTVoCNZZJR642fnpPUI/lAYsKFRZ+iLAA=;
        b=QFufmDNxkJRpizrkjEqw1NCMnkPSdObatnNHSVs8jVNo9F9Bma+dfpYmocgWMhdCo7
         BhoQMCyV2PAyjgkkmDsUULYfc6PHX7+a4DbGKC/l4oyAG9ZeV1mBWoCN3GIFHXadIjp3
         OuzKg1n+Pp5tTjCQYr7OFQXcRKlGHgXkhCrrqNofyd7y/fMcqiyq3YbIOHNPwlu1MsX2
         X6WPwKpi95zWMmAVv1QsLp+n3g3/NCFyX/o/miwwbPmc9/74QnGdRQwX1N+if/4CvkIU
         UctgJmU+BOSbTegKM3MDGmx7Gi/2LfMCv7TCkW2CJ1hmqJ0/+1liRH4ID0bxZUKiP48u
         OvYg==
X-Forwarded-Encrypted: i=1; AL+hErG5iOEI7p9Wks2cJmJvqZjfmx1bV9Kr1gzy0F0bqbAq8YuNfp6Pi06xPdcs/sHtK1cs7yd0H45WZlbu@lists.linux.dev
X-Gm-Message-State: AB4q+uEEWLwPWQ69N1m4ENYPnsCL97To3EkrINHh4pAFtY89Wv7vIz/L
	8MtnD0hhJp1xY2Ff+VOnp0BTH3dprOluRDL1QMH2oclgmOexdYP4GumsxAX3qDWzys/qujy+VoG
	7haD0
X-Gm-Gg: AZFdTZcP1s1K3udPHYBLnj0SOlWF+KuoLCMAUyL27Wk66vMLa7l4zAVzJEY1Kx728Tw
	9obtnoXS9u0PtGgcsTAnav09OddsYjY7ZAmpin/UHLavcMeGVXu1VEmku4nLLtOXqSbPJ0DHIg1
	IhoxH6Jbw3tBf99if9stdehjzyvu++rHOgtdlk3iiS1UpcUUEk5PnGGPcd17X59BjiQ3U3NqxBv
	zlBNHmOc79ozNIYn6zT9gdBHDPy80aRwUhgBjkeOgzXLlI6dwXywXp18gG2gtxqoAZeyTPJSyXo
	FXkGKA+kCfxTLLANd3LTXB9apRdnWk9fa/v+LaBMoP+hwidy70GPXTrZ/DpMu2K4WmmaSbkVoTc
	5zO1v9/aadhVhZWETx598MBO+V6FUGHTKWd93UVoue6qvKy7OBBQBD0AB3YeVu/PmklXMQkkoO/
	PtPnjnz0HCn2oAm6q66uKOtvYx+xNIaCxXhw6id+AKp0J1c/w+j5Tix/UTTed3hAjvX6qY5YqqN
	eJ9RSntJTfkvH0BXA0wS7w9vYnWsljx4iepGKRgDcw4CIk5vM62Q9keINafwhfjCBzPCsg/jpqj
	D6Meh24ui+1+4xsOQrMOPAhM7+8LM8oI9POe65cwctZiISQ83+4erBsrt+GDF4PMkYV7oiDDlQL
	ddeWw+YyIlK6jX2jc/Fl8q5QxR2bLz/Gh5zH1F59sHb9c8caFMpKaCXGVevvOT6iLODaBGWBpkj
	rPa8dF7qqcpAYam5gGwpSO5vYk6+B99haRbNLfHKg86I3mhOdqhQNryn/PjRDQ1Kg0rJ7glG1f9
	BJsOl6oI+WDaqUI0quP/BMVpSsxqA==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr210514515e9.18.1798225403105;
        Fri, 25 Dec 2026 11:03:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm40610549f8f.58.2026.12.25.11.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:03:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:03:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
	devicetree@vger.kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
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
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Thanks, these look good. I reproduced each of these and have verified that
this series fixes them.

As an aside, this isn't necessarily something for this series to fix, but
stale properties can also get in through kexec_load() as far as I can tell
since userspace supplies the device tree there.

On arm after kexec -s in my tests doing kexec -c from the second kernel
ends up passing both properties on, and the third kernel then oopses in
__kho_radix_walk_tree() during early boot.

By comparison it booted fine when I removed the two properties from the DTB
first, so maybe that's something to think about as a followup.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
