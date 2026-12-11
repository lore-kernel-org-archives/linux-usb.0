Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017279;
	b=nuyqYfDc6U4yM/W53ADQSS+5w8P+4+IWhPha6xjtWwfxa1qbtnPncZN7PvZv78E1Vt7g
	 kpEduHZ5aJ0yWrPWqDnuTRC9KI1xF3m9xYyh8HmcL+MMWrVVnMqsvNVGyu2dADxWrtnP6
	 2VeetKgxbAySzHOban7MKq+FVVZmxSBvn1XmeVl/74fc3CU3rfEeMRaM9TaeNZCkYUUXw
	 LqOvoB10JvFubZ4yJ4xt/GSt7mtJO/BpCgkzuRetwCHHAyXWFhnxitogrdkE0OBWP1a1g
	 NOL/n1gmkvB7lqmNIH2PYboT4zxvzEglD7nzFhBSQk9GO9wguV5iAjpB32rF+qJyYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017279;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E8XnfnQnPp8udpd4h2N3TI316ae4lUUDu0vEVy9mFII=;
	b=2bhowfX+xTNScdgeciNtMH/dBcLEwX9wFInTWrI9J/XLwGegmcSaaKGhbNcR00nepRyM
	 yoGi+lwvRcOSH0ALlhbik6j7QOWnxnhY/PFvzLmX4+ySHzohK/aOCGYippzahy+3/lvGW
	 uYMGt2ydXNoe+Nv9lSLOs8NAL2Jcjf1adAkg68eGVV4dpZaiLQ94JejPd+rmLhvHxVy/6
	 3qfBbOtbl8JfqobxyAkBQe9N8rcREGr+Lvw9vp/bk+4Mf9drHa+r3CjDF6Gt9/cplCCbw
	 hwXOntfzVQ026OP8nHDTCa628gCNd8woLBwOE3vFOaSeml+CMqVoqTJ4+xOay0TxG0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B988pVuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C5E606A32E
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 19:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B988pVuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE6E1F01563;
	Fri, 11 Dec 2026 19:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017279;
	bh=E8XnfnQnPp8udpd4h2N3TI316ae4lUUDu0vEVy9mFII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B988pVuh6JX5edoMcwPC+nkLA28Emb6JSUCCz/G23yWKFyEIwj5tP5guBF37tmeay
	 KLR9qX7WbHarlK/leOwbV8u8ApX3h99DxBI9KPMJL7y8ulTKO7R9q4wjiu1CJB9avu
	 Bmhx5eSDfwn3OLpwMwC7YDPOqTHz7wEDKic9MDHu5LkeL5MAZJzMTg/9ShgL/vLU6e
	 IwbZV/7Tf0IPuwRWwylbm85zZvw2CKBHJ4vqg31OWe+77UtH+5P4/8Vpn4An83KCX3
	 jgYxNmFH8b5IC2NPc2OMxz1FD0ROGv01VpGbwy5nysKVpzIwmVFrwvfNRtBSX+vVIm
	 TrD2XWEBXrKMg==
Message-ID: <3216983c-848f-4fb8-9c18-d13500989623@kernel.org>
Date: Fri, 11 Dec 2026 13:27:56 -0600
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
Subject: Re: [PATCH 0/3] thunderbolt: Wait for DPRX before creating the next
 DP tunnel
Content-Language: en-US
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 westeri@kernel.org, YehezkelShB@gmail.com
Cc: Sanath.S@amd.com, linux-usb@vger.kernel.org
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/26 12:35, Basavaraj Natikar wrote:
> Since DisplayPort tunnel activation was made asynchronous the next
> tunnel gets created while the previous one still waits for the DPRX
> capabilities read. During that time the first tunnel consumes as much
> as it reserved initially so the second one ends up with a reduced rate.
> With Apple Pro Display XDR, which has two DP OUT adapters, the second
> tunnel is limited to HBR x4 and the monitor cannot be driven in its
> native resolution over it.
> 
> Patch 3 fixes this by deferring DisplayPort tunnel creation until the
> DPRX capabilities read has completed, as suggested by Mario. This
> applies to tunnels using bandwidth allocation mode too because the
> graphics driver enables it only after the DPRX capabilities read (26 to
> 33 ms after it, in 21 runs out of 21 on a host that uses it).
> 
> Patch 1 fixes a HopID leak in tb_path_alloc() that we ran into when
> testing this. After DPRX negotiation had failed
> once, the second DisplayPort tunnel to the monitor could not be created
> anymore. Patch 3 does not cause it but makes it much more likely on
> kernels that do not have commit 9e291fb1ad0d ("thunderbolt: Delay
> re-pairing DP IN/OUT if DPRX negotiation fails"), so the fix goes
> first. Patch 2 adds a KUnit test for it.
> 
> Testing, all with Apple Pro Display XDR:
> 
>    - Patch 1: the test in patch 2 fails without it and passes with it.
>      The rest of the thunderbolt KUnit tests pass as well.
> 
>    - Patch 3 was tested as a backport. That version still had a
>      "!tunnel->bw_mode" condition in the check
>      which is always true for a tunnel that has not been active yet.
> 
>      AMD host that does not use bandwidth allocation mode, cold boots:
>      without the patch the second tunnel was HBR x4 in 36 boots out of
>      36, and in 7 of them the monitor came up in 5120x2880. With the
>      patch it was HBR2 x4 in 187 boots out of 187 and the monitor always
>      came up in 6016x3384. The two sets differ in the display firmware
>      too, and the resolution depends on an amdgpu change that is not
>      upstream yet. The tunnel rates depend on neither.
> 
>      AMD host that uses bandwidth allocation mode, connection manager
>      started with both DP OUT adapters plugged and the graphics driver
>      running: without the patch the second tunnel was HBR x4 in 5 runs
>      out of 5, with the patch HBR2 x4 in 21 runs out of 21 and created
>      78 to 85 ms after the first one.
> 
> Basavaraj Natikar (3):
>    thunderbolt: Fix HopID leak in tb_path_alloc() error path
>    thunderbolt: Add KUnit test for failing path allocation
>    thunderbolt: Defer DP tunnel creation while DPRX is pending
> 
>   drivers/thunderbolt/path.c |  8 +++++---
>   drivers/thunderbolt/tb.c   | 36 +++++++++++++++++++++++++++++++++++-
>   drivers/thunderbolt/test.c | 37 +++++++++++++++++++++++++++++++++++++
>   3 files changed, 77 insertions(+), 4 deletions(-)
> 
> 
> base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658

Reviwed-by: Mario Limonciello (AMD) <superm1@kernel.org>

