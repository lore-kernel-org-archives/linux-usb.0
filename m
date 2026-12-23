Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060897;
	b=ySRxDAosS7ZMWtMX96zTPYfl752mWdv2yi8WoexAg+BAcCa8j2llT3wm+1KtZf2gB4hS
	 GqwpkuX/HiGhoy7eSqU+zhKGbKTpp7QkiEhObOtGAWVO9GerGmQzIZdJzlZ5OmXJ1VVh6
	 EbtIgP/FjbJ7qykNh1pkkHjGGYKmGAB0ErF1K5Vc9Jcgh+8kA7mxfemIwrgutWOH2Kzi1
	 VOVAdC13ndLC6dh6z0zTXjDm0yKJ/BiyDLYoBDkS5Y1k+ySmQZ9fTEHPXlA2DYjoIKvrN
	 sikA8h31+NU5syax16qaOKsDLgr1HD1cgc63XbyaX6luj6C1IxNJF+Lj67ky+cuVL7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7jBboBhxdPk7bnCOl5FCI3eAE03Rg8A37D9I1oEyMY0=;
	b=PBm4bbp7FUm/8sO4XltOpjaYTlyoXerSMwQd9YRFEnHqQ/0pSU71V5xLORF0PMw0zM3f
	 C7PlJjBpX3HFgYhVWiin0UbN+p7OcxUgyM/FOdJ+UslcnInoYX8z7UbDFDT1Nb7a1IrR6
	 Gw1+pCvccbTSzvCmhqlJ7rl781t8cEwWMjNR51VXZCr0KZdYYeroAk66APOqN7K6VREWA
	 c7aqoHyBRlBYVVrPJMNyZsqkD4bV4QiWetef2zZJ2iH9tb0o+PwM1A9PRFCgvUmUAAdzX
	 4EYQ88d8hj70brhHb3BfbjOGRn7/mSCE/TOTnOyE3o3wIZ4gvi93eckV5gzsAoeg5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ucn9iJo7;
	arc=none smtp.remote-ip=95.215.58.154
Received: from out-154.mta1.migadu.com (out-154.mta1.migadu.com [95.215.58.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8012606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 21:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8012606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ucn9iJo7
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WVuEm010yQhLfQxwAmN02tYkWljyvTh9taduHTWUcKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798060893; v=1; x=1798665693;
 b=ucn9iJo7GwnXCzL71TglL5XQU+MgLDRf56dtUtuaH6b5WdEia+5oelW5NPY0eQ8KPaZ4uSJO
 v+HfBD2hsUEVPiOGAjxU38+KWWMDGT49dvZ49vrK7WoQSBH946F5UTVNewPJ052bsNRtoKBeBha
 TNJ22hHZJPeDkpWuFX+m3PWc=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4174706870f6423a;
	Wed, 23 Dec 2026 21:21:33 +0000
X-Mizu-Trace-ID: 4174706870f6423a
X-Migadu-Flow: FLOW_OUT
Message-ID: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
Date: Wed, 23 Dec 2026 21:21:28 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
To: weidongw@illinois.edu, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 21/12/2026 17:18, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> generic_ocp_read() returns without writing the caller's buffer when
> the device is inaccessible, the arguments are invalid or kmalloc()
> fails, and get_registers() copies uninitialized memory after a short
> transfer. Callers such as ocp_read_word() and
> rtl8152_get_ethtool_stats() ignore the result, so stack or heap
> contents reach user space, for example via ethtool -S.
> 
> Zero the buffer before reading and allocate the bounce buffer with
> kzalloc(). Zero is what kernels with INIT_STACK_ALL_ZERO see today.
> The 0xff used for failed transfers since commit f53a7ad18959 ("r8152:
> Set memory to all 0xFFs on failed reg reads") would make busy-bit
> polls time out on an inaccessible device.
> 
> Found by a static analysis tool.
> 
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v2:
> - Zero the buffer in generic_ocp_read() and use kzalloc() for the
>    bounce buffer in get_registers(), instead of initializing only the
>    ethtool stats buffer, so every caller is covered (Sashiko review)
> - v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
>    no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   drivers/net/usb/r8152.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf..c2892b33b482 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1372,7 +1372,7 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
>   	int ret;
>   	void *tmp;
>   
> -	tmp = kmalloc(size, GFP_KERNEL);
> +	tmp = kzalloc(size, GFP_KERNEL);
>   	if (!tmp)
>   		return -ENOMEM;

This change covers the case when the amount of transferred data is less
than size of allocated buffer. Maybe better copy the real transferred
amount of data (ret value of r8152_control_msg())?

[...]
