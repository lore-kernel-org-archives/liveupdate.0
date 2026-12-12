Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096031;
	b=nnjG8P4fikypUdgUFMfs97dmg3bBnNoBdTNO2SGJ1x0iCdz4A1WY8IuO8lQsjviOnxyl
	 r6I6jo862wZqJXZp68l87mIVv0VINn0bbkGXES8oqyePeo+aBGUE3Yi9F9uRfHR9zBuRb
	 3UAB3DhMzk5S3drvWUym0Hdhdu2Fl4Ta3uX7nYRZvo7LbFQsQgL3ITPmCI3PE/3F1NK9a
	 aQ7/2+rI8EOYNzjc4YWzT/Xlkq6Ai6pzhqNAXZz8CxyFOPr19IhC3tPXV2Z0hqZ+57y2g
	 bvEj8lvGhQBeBS9MkFKGI0dj8WL41DB/nZdPxTepQP8LVWNGz3RjHJTVGMvAhifyekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=Nub2BzapajROz0MkgdG2C5b7aVFOnjkHutmbHvbQ2gTn9FxKtAHJmTqvcVLZtCPZlZ6h
	 l4fulAqwIHzR4p0Ql1mlwZNw0x+mF5nLhLCj/HDmkGuiVLp3J3LDvI44mAXlvwStqpcBW
	 x+Qifqsnzqp3UI/2WmDw5xXPuIb8OU3g7BvFU41tm7uCEKDHgtzyHOb4KXnthgUUJdi9R
	 Au+33mODzqmpq98ogDdr+jCbvWQxbcmM/vyUBrGaSpwQ/gLEdD4m0dq/JD5Xhz3Yxtl5j
	 gK38jppgvHghz8JOjgOyiPy6TfmfZ7+C7HDvwoffSWyQKbJszb0isRaNOJwsxVchgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iTvp3HGa;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C68606A31D
	for <liveupdate@lists.linux.dev>; Sat, 12 Dec 2026 17:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iTvp3HGa
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so9221415e9.2
        for <liveupdate@lists.linux.dev>; Sat, 12 Dec 2026 09:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797096029; x=1797700829; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=iTvp3HGanTmAPzpW26MVKvThDC/DR8TvrW5QnNWXPS5M6XYnZETI1IQ/uWO6Mdev3U
         2M2qEZEWXNRjzuk9gHzhkcuRCa+VQrNyq/sNXvkZryT6YtaNUKRZyNE77nhsJRJEIziD
         6xX5IDx7ZD9+ieZvPJpTjfeOidSbyTBuQ/bPM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096029; x=1797700829;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=pRBeV3h6+ifncPhoWOM6EA0KXsDojxIsgKn+YBC2Cla4MlvTfwlVLKERK72X1HgcPn
         +0///3VORgFysdqw3WtN5fellBQoxjKm+HkJDVG+A2ekXkApv+m+EOEmv/RqMFQ4wU7d
         GIFRkZ+nxHGWGGfOrJ2Je+Xlp5SexfMN6/Z39jcroaV2YqZOrCclM49CfWjr8dqkxD7v
         SRzfzyboQ1uP/iTKzGhc0hKb7kXre0hT/RkFCIMVLGJlR8V7G/WQSl0XbSXnITWvJqZi
         kG2kUdRAxpqj/usbK9xjEYBdXLxS1VWhNqVwUX6W+/e/tKt9PP727nyDW8YasZt/pStC
         BWxw==
X-Forwarded-Encrypted: i=1; AL+hErE4YVZ6JBaxmgRGrFTtEJNRbRcjnqrd1HZUQmjx4JBr0RxO634bGtS5eNp230p/v/AteEdv05S0Mok/@lists.linux.dev
X-Gm-Message-State: APuU4Z/Q08O3zfHVO0lgIkTE2PdLusNaitKzqZvCiWhO9FGV56usI4cA
	UYYk7viM99UyxgIgtr3sZdRljxoiYS4cIIp2IGElQAMbRkWTmCAZpp2VBfLM6drY2mI=
X-Gm-Gg: AZFdTZfAQ2bc8fHyP64gUG/qo3hGB3dv42ML7l+WwA2S6b6/V3ZQ/JXtyFh8MwR4LqL
	9YfEeHdX4zooeL3F2kphv1gvgUSEKhn7yKWMNGZlR5ZZD6rKD0oLnIeOxXHdfu5ZihJ3BVbzVKN
	4jH9IzSmZwQznrF6nwERWyQAZdO8vu8UUF375VyXA3ndjCM25EgASFqFYRUAMLH83jzz92Xf/Pc
	aZI7C8eTu8sZDTJZZznGziekAzySrTo7uJMSXt7D5EHEOPtfUnK9THxl/40JQOpBEp0FbLy4xeY
	K3rJXViZ/mo7LGlSHi+t5zIHy6Q3UxtsMzcq2v3FDGCm+hoBKCyAVqdqlAzTzQjllmUg20ZkHvR
	shs5++VpplXcFCww1+WTqzmuIVxLs/MqeR9X2MZsc1wKyXqLW2QdKj5Wnsl9v0eBq0eYusYzl82
	RyAfgm/phgIKejALEimJ+AbjUh09m6Hs65pKaT46JxqJZUUaX7IvC8WHCOr5UJRiA4qQfv5BOVn
	kj8HVeui7iwDZVwXzvyUY2L9vGzZfwIN0h62rI8nePht8/ip1Wncv6+qMaXH45nNqQOXnx9NlRg
	hRGUcJdjrRTqhWOgsMGnc1ErKAfb/rPNzB/iac8ZonltbEk9w1U7lDWCbX/g+0nf6CjvhNbyd3F
	Itic3BHaAqvndsQDnHZiaGzmsEtFGURwwwI1SZJrWZBXeYb7lZ5pn2Rku1lvLCk20iInBU/9KVJ
	t4dgQ7MdOWigtheDAHm/91XgMQr/q/3xYcptUvAH1c2qIFDSMTCHwVB2h6
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr25723735e9.22.1797096028946;
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm204752645e9.5.2026.12.12.09.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Date: Sat, 12 Dec 2026 18:20:26 +0100
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
Message-ID: <ax2CWh_p9ugz4IlA@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
