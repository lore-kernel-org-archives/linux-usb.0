Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201090;
	b=K33WPOQNW9c/8ufeiICPZNN6EtxgVvaqvaCrduN2gZnnxwLroFU3JGliqQ3pYkzTrTGm
	 VIHfwwXZG7f003is2DBU1Cdsd18RpEtYkpGyTl8BfyIkZ116Hl7jcO3EDzsfBzHsw68na
	 wM0YryrRr+DY/Q7vCTwqYxG/3ABGxHzGPJdNR3ADWDb0cu57vLcWOAcSvRZDHWnaWJGGZ
	 N77ahQ89j9QOMugslUiwweozDHtxXcGoDDOo7OOoCCsnA9kckBckFoSr/5dMbeAkM9Dir
	 JyxCc8a9potKM0lqlSuoY+9yhNcv5/g90LWlqMLSM77zRptxCqz28b2TMixTeZFJzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201090;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IARZYkjOtZk0So/tUmSxBZHtdE6W5UhTKQ3FyVru7Bw=;
	b=ttSgs3kV+rDmKBeauMkvg4ryAKJQMM5JSRX2aQpK8HVneSvMBOSV0Q2psYCLCufhwdTR
	 3tNjoAjAE7tUl9MybDyx6MsWtM3bzq9PcU3P+lmV7Rf8DnSiCVZRiCKcEEKQb5hVpZJMU
	 vj2ZxSywGHxoTnLIvfKHYcQX4fHlxZYAOlC5XJ3X2+LXvKKme2nGwYxE0IrXpiWFaF4/g
	 +PE5pPpJUhiOFSiYibXNvP3d2Z4d11Oqvlv5MnKPKF+/2eFFcebbLCDXMTp9wn9JJcT7p
	 3UmPa9N1yRg/pWzNc5ECIt3rXsqQK6shqQn1KN2z9cTnIOjfnCDXm6bPa9kIjYs6KFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh9YGZBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CF8606A32D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 22:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh9YGZBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1A21F00936;
	Sun, 13 Dec 2026 22:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201089;
	bh=IARZYkjOtZk0So/tUmSxBZHtdE6W5UhTKQ3FyVru7Bw=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=hh9YGZBgIw2JHKPDvjE7WsHaTUb23pnydMlCgDRFGapt76D02Uq/kp2naYIcmoY07
	 d4nclQqlkMlcNhe24WwvlL7gxiBvnuF9DxbK0G1xUm9XzdQ4BqV3eCTN/u7Q9qtbaG
	 5FiVGkdA16mNHtQtMxP+kUFu7T99pFHgnyDJQ+cIokdOZNz0dhL13DmfFTbKI/VF9Q
	 EZi9juaoIjEHnE+w7ItuT9/+d/zx9Ft82TPFmMcjhSIXbO1wS5JWj8OYKfdIhcTiZA
	 Yk0QPOv6Hiind+ef9gcr5ggFpz76t34IsRWopuhS9vhO3D/hjABGL1DKWPIR87exOX
	 0InulQkXZ0HNA==
Message-ID: <87b91e18-7dec-474c-a3f3-ef968e5c78d1@kernel.org>
Date: Sun, 13 Dec 2026 16:31:27 -0600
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
From: Mario Limonciello <superm1@kernel.org>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 westeri@kernel.org, YehezkelShB@gmail.com
Cc: Sanath.S@amd.com, linux-usb@vger.kernel.org
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
 <3216983c-848f-4fb8-9c18-d13500989623@kernel.org>
In-Reply-To: <3216983c-848f-4fb8-9c18-d13500989623@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 13:27, Mario Limonciello wrote:
> 
> 
> On 12/11/26 12:35, Basavaraj Natikar wrote:
>> Since DisplayPort tunnel activation was made asynchronous the next
>> tunnel gets created while the previous one still waits for the DPRX
>> capabilities read. During that time the first tunnel consumes as much
>> as it reserved initially so the second one ends up with a reduced rate.
>> With Apple Pro Display XDR, which has two DP OUT adapters, the second
>> tunnel is limited to HBR x4 and the monitor cannot be driven in its
>> native resolution over it.
>>
>> Patch 3 fixes this by deferring DisplayPort tunnel creation until the
>> DPRX capabilities read has completed, as suggested by Mario. This
>> applies to tunnels using bandwidth allocation mode too because the
>> graphics driver enables it only after the DPRX capabilities read (26 to
>> 33 ms after it, in 21 runs out of 21 on a host that uses it).
>>
>> Patch 1 fixes a HopID leak in tb_path_alloc() that we ran into when
>> testing this. After DPRX negotiation had failed
>> once, the second DisplayPort tunnel to the monitor could not be created
>> anymore. Patch 3 does not cause it but makes it much more likely on
>> kernels that do not have commit 9e291fb1ad0d ("thunderbolt: Delay
>> re-pairing DP IN/OUT if DPRX negotiation fails"), so the fix goes
>> first. Patch 2 adds a KUnit test for it.
>>
>> Testing, all with Apple Pro Display XDR:
>>
>>    - Patch 1: the test in patch 2 fails without it and passes with it.
>>      The rest of the thunderbolt KUnit tests pass as well.
>>
>>    - Patch 3 was tested as a backport. That version still had a
>>      "!tunnel->bw_mode" condition in the check
>>      which is always true for a tunnel that has not been active yet.
>>
>>      AMD host that does not use bandwidth allocation mode, cold boots:
>>      without the patch the second tunnel was HBR x4 in 36 boots out of
>>      36, and in 7 of them the monitor came up in 5120x2880. With the
>>      patch it was HBR2 x4 in 187 boots out of 187 and the monitor always
>>      came up in 6016x3384. The two sets differ in the display firmware
>>      too, and the resolution depends on an amdgpu change that is not
>>      upstream yet. The tunnel rates depend on neither.
>>
>>      AMD host that uses bandwidth allocation mode, connection manager
>>      started with both DP OUT adapters plugged and the graphics driver
>>      running: without the patch the second tunnel was HBR x4 in 5 runs
>>      out of 5, with the patch HBR2 x4 in 21 runs out of 21 and created
>>      78 to 85 ms after the first one.
>>
>> Basavaraj Natikar (3):
>>    thunderbolt: Fix HopID leak in tb_path_alloc() error path
>>    thunderbolt: Add KUnit test for failing path allocation
>>    thunderbolt: Defer DP tunnel creation while DPRX is pending
>>
>>   drivers/thunderbolt/path.c |  8 +++++---
>>   drivers/thunderbolt/tb.c   | 36 +++++++++++++++++++++++++++++++++++-
>>   drivers/thunderbolt/test.c | 37 +++++++++++++++++++++++++++++++++++++
>>   3 files changed, 77 insertions(+), 4 deletions(-)
>>
>>
>> base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
> 
> Reviwed-by: Mario Limonciello (AMD) <superm1@kernel.org>

Well that's an awful typo for a tag.  At least you know I'm (probably) 
not a robot :P

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
