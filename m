Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066187;
	b=IujjKZKBbMtjahOADBYiELbbFilKucNDkvGglUim6nwnCDDXqQJfkkSLigupnKp+rLeD
	 4lH4WlDrKmSRKdrMlIq482wVKIHtWABy97aaAiqstkPY+ZEV+azu9Q9NIWy+rjGCnZYvQ
	 JSBslAGXrkZrMolYTQ1Rn7MNXYfN2CFNd0bDtTpVxQA161AxLrITGLHi7MNEyWznza7Sx
	 nLg9k2h5NyVHUfWyoLP/v3XXLEzHU0CjQuxylYJipU1f/XheenhRt34pNfpD/VYBhQBpT
	 cbpTLlRxMdOwiKz7q4yeMlMdJyoyYjlcHy0HXzyvcmFXt+7pxc0g0RZ6XoTcRs9ioSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066187;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KvB0+UvqfFouQ4I0KvANLJNZFA9dqNL2apbCvGaK3LE=;
	b=vUseoRF1XpMTuYCvXmXBBO8h1nk370+z+SA+KLWZInpZ7gnC/1C/dba03BVuqP6QRkPy
	 Osf5S8gZrO5G5sPrl4hWYem3w/1ot38tw47BJg38M0m3BeWs+7CjbKe7Upr8lSp4nAl7N
	 O9hOMBDp2oCWJ0IbuvOvPIDvdS8KvAEG2L45voSN1Nv8QJGYCiMM8YOB4232nxyLoeQBI
	 bUa7cPGvOFVJVfpCIjNQZ+so6eSGc3E1DlLR8lucCc/A1xSKCLPPDVi2SBvpYTY+BwpLS
	 D7Xh5TNHpO78sa0S6heSzUpsOqKWUI0fp4Le6ToMXDgYxHN78Xo9OPytI7bNbrp9Hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dixg0yRq;
	arc=none smtp.remote-ip=91.218.175.252
Received: from out-252.mta0.migadu.com (out-252.mta0.migadu.com [91.218.175.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566B9606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 22:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dixg0yRq
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n4DkwGMnfhj+5bybVV3hhpeoJuBQgOjyf5np/y+5KpA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798066184; v=1; x=1798670984;
 b=dixg0yRq6jQfzwZCjFcVBsBTE72UIj8FGjxZVLtT9A3zDqXeQMlXwOuzI9WP/DpJ4bgkSJB2
 RqSjgUG/sBVHrZyFsmlY43niVyUwfiFhp610EddYIh+tbGldeAStUBOnUBPw04j2eGPfiosKOne
 23LihOTLEbG0TEf+c0khcBmw=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca151415a7248a03;
	Wed, 23 Dec 2026 22:49:44 +0000
X-Mizu-Trace-ID: ca151415a7248a03
X-Migadu-Flow: FLOW_OUT
Message-ID: <384ea350-7428-4bac-ae0f-471fb9cb7252@linux.dev>
Date: Wed, 23 Dec 2026 22:49:43 +0000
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
To: Weidong Wang <weidongw@illinois.edu>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org
References: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
 <20261223222448.2860298-1-weidongw@illinois.edu>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261223222448.2860298-1-weidongw@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 22:24, Weidong Wang wrote:
> On Wed, Dec 23, 2026 at 09:21:28PM +0000, Vadim Fedorenko wrote:
>> This change covers the case when the amount of transferred data is less
>> than size of allocated buffer. Maybe better copy the real transferred
>> amount of data (ret value of r8152_control_msg())?
> 
> That works too. get_registers() is only called from generic_ocp_read(),
> which with this patch zeroes the caller's buffer first, so copying only
> ret bytes leaves zeros in the tail, the same result as kzalloc().
> 
> I used kzalloc() so that get_registers() does not depend on its caller
> for that. I can switch to memcpy(data, tmp, ret) in v3 if you prefer.
kzalloc() is more expensive, plus no need to copy data, that was never
written, so yes, switch to memcpy(data, tmp, ret)
