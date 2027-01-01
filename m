Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.87.85.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831735;
	b=R/XMrNF9Ag6Eh/AQs2y86/ivm0lt2AiVQbvHwwZLaefjCeGWrXgnyJ7dXLbEW2zJTNHY
	 nfb0+c6Lp0nd/NSSAXW9Mcewm0S9qRtxx7mfUhlm9Xt7wi6N8pRrXHDyJ2Il8fpPwNp5G
	 Qqg0TgVokhtqvhxvFFSrDrH6qeDNxyIiWUhU9iwhU/MXjCwqlYfv1EtEQ8f0L2aTwN/JG
	 rl9AIUh3n+Czk1lsjqlX6+pEINyH4ihWED6+rDq1GSTG2GWND7hZ0cyhTiCGSuOMBUNnt
	 WoYdCdFUpkZI4VlxqwbmP2r+1nprqRKlskHpjrQrZkrRT7067wrm9fX8766ocmjT+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831735;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=OxOB+SEb4DKXbpnQC0d3OAXDqhYdKVO/2Rgxoozz2gE=;
	b=lAOSwd2CSZ4B/O9WkImJBXQ6c7tjEL5EFjf16579KsZ2NOxjWKt3GawyHsf6nZdsa+Mx
	 VbWQHIrtotjfy4p2ZKy/JruDqM5+reMNsStTHp79FSC6Go7kiABMml1K38LYb2HkS9HZN
	 k8STlOeZjp6bgMv6KbVV7k/VEJD/0VxAOWweQ9JPnpw7U5WYDCRHlLydpwLmqaLO/+gPM
	 hcGyzOU5RpCMj8eX/6wZS3OzgE6ITn/S+UosVlHf5IOSD52BJiZyLqJbq9TnAYGLqduOq
	 G/GZT8Ha19N4+FWBodB/nS9OTHezuirpN6HI9EuLsykCkVIU7mLa0NIAPv3bk5CVlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sannikov.dev;
	spf=pass smtp.mailfrom=sannikov.dev;
	dkim=pass header.d=sannikov.dev header.i=@sannikov.dev header.a=rsa-sha256 header.s=mail header.b=ODbiwiSH;
	arc=none smtp.remote-ip=194.87.85.103
Received: from mail.sannikov.dev (mail.sannikov.dev [194.87.85.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18135606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 19:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18135606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sannikov.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sannikov.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sannikov.dev header.i=@sannikov.dev header.a=rsa-sha256 header.s=mail header.b=ODbiwiSH
DKIM-Signature: v=1; a=rsa-sha256; s=mail; d=sannikov.dev; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1798831710; x=1799436510; bh=OxOB+SEb4
	DKXbpnQC0d3OAXDqhYdKVO/2Rgxoozz2gE=; b=ODbiwiSHVaih6mim7U/zbyutWHUqgLl6Km1c
	J1bBInneyGHmB6gK4WQHKZyC3zIzb/fQELzZut75bfvRVw7LZ/+z8NPjJW3uCmNc6QFaUzCUr8f
	NAYoYanFFhmNQNIUjeQTLco3U/5dKk3rGA5tq9Eyj7W1xtglFlo2ptUOU+A8ae1GHmLV2XZvdkV
	/t3+C84Igg0BZTriYy2jGenTZnQ+EXjKQtOkIWX202tib915iSJkboiV5mig4Ho3jQCqPCqBtlG
	nsgzqCWUBKXZmv/S6Gc2OY3y4qDoHETmxK9FvMADB5Lslehy2BO1R934Lif4c4qD1JL+7r1Sc3+
	X86CIw==;
Message-ID: <c0213058-f95f-47ce-a26b-31c96a7c3dbb@sannikov.dev>
Date: Fri, 1 Jan 2027 23:28:28 +0400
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
Subject: Re: [PATCH v2] usb: typec: ucsi: Retry if notification enable
 timesout
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 linux-usb@vger.kernel.org
References: <20261104205654.3518943-1-mpearson-lenovo@squebb.ca>
Content-Language: en-US
From: Sergey Sannikov <sergey@sannikov.dev>
In-Reply-To: <20261104205654.3518943-1-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mark and Heikki,

On a ThinkPad E14 Gen 8 AMD (21Y2, BIOS 1.08), I saw a timeout one
command after the exchange addressed by 4b8dca8805f9. Has anyone else
seen ACPI notifications begin partway through UCSI enumeration?

Both tests below used Ubuntu 7.3.0-1007-oem with the retry backported
and local diagnostic changes. I have not tested this on mainline.

With polling limited to SET_NOTIFICATION_ENABLE and its ACK, both
completed. GET_CAPABILITY then timed out. A read after the deadline
returned CCI 0x80001000. That read cannot tell us when the response
became available.

I extended polling to selected pending commands and ACKs during
enumeration on 21Y2. On one reboot on battery, the trace showed the
following times in seconds since kernel start.

   1.411  Initial SET_NOTIFICATION_ENABLE started
   1.867  GET_CAPABILITY poll returned CCI 0x80001000
   2.071  Capability response acknowledged, 16 bytes, two ports
   2.677  First logged ACPI Notify
   3.340  Final notification mask acknowledged

Both ports registered without a userspace rebind. The first seven
command or ACK phases completed before the first logged Notify. I
cannot tell whether notifications were lost or delayed. On a separate
boot the stock driver also worked when it loaded after the root switch.

Would a controlled comparison with delayed probing help, or would an
ACPI trace from the firmware side be more useful?

Boot trace and experimental OEM changes:
https://github.com/semx/ucsi-e14/blob/main/v3-boot.csv
https://github.com/semx/ucsi-e14/tree/main/patches/v3

Thanks,

Sergey Sannikov
DevOps & Platform Engineer
Infrastructure Automation
sannikov.dev
