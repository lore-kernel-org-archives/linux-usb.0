Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107408;
	b=06cxypr0Zm6tWP/62YX4DkHDl5Nm0l5K4vX64o6kKR5VpgK2OfbOf3Px60UWczKEOb0Y
	 C4m9xMXGhYst4EHcgjjYLdNBZB7CTLRLqbcq+Rh5n+l2p+vV8RSTxg6Dfv8KVtZGsJQB9
	 eJmL1zDQ5UsZpeS7vgcZmAY9NsfmpzDbJcw9Q7+XK+X9cdGc/zBnIyDX/HKE2ftF960fA
	 bBPPAaOh47NmjVQq7G6E65OXyYAFwvDNH44nuKlRRDKlmCQN8HyA8LXGJ9HY5rnvvo4go
	 mAQ8ODgosGX2UO1Pa8LxQMmYLorM/xQv6025YR66yVTj9eSeMREa62DqiQXnQvbBZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
	b=aBGaac5SkAD2xvxzNK49yz7iriuudtAcWZ15ZeWn7syU//YShSqfQf/OZwJSTgjGodAQ
	 CY03v2yT+YDMucFwrxVWOf9VfJcb9OkX3S7Txn5GromG+zAdV1QwxRglgYSEJXRSWAzFz
	 U20hUHWMFuw9aSwgKJwLzF8p6loGoHviyOJ4NTUFlJCAcbxq4snr1S4mVPvkB/d6oN1OR
	 gQeZI7a300t/z+aVsvl/4ENSxQGNTmhyNWkdI1kufehr9E7Jtm1l0o8ONEJYdfuBLZYFo
	 +gXvtQRx+r33Tq8FXX64tfhj8xB1sHy5KnqcmINWgpcTP1DTCjJftjE8AgcRa1Ndyrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aKi945/A";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D614C606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 06:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D614C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKi945/A
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4983950a91.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 22:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107407; x=1796712207; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=aKi945/AScYDVy3+1l1VIN7gDhztsYBeI2LVeD3Z6yVoXpRbKJb459fG0LmOTtKOv1
         e0uawFNUUKCOkAU9MgsNUtgI0dba9l31Wv2tJmKb/7ACASLA/D6KZNAlvxrHzBSxcNxH
         GM/esFxCmfcW9u1xwoHgZT7oktAYe9m1x8H74TOnrvPXXl6TefxZlYlRGQJ2V1xz3HTM
         g/CF2eIcrWSf3+1YdYFGq6OtUqVMbs6eWQ2KLt4AMkDdsmmhL/yMkar43/2ccNuGNSaU
         r7xTqXLN2louLcvnYZZFsLh1zCHxGtcczIqgH0lD/yfsvo17LFsn6rM1/UM4CpV4+3aD
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107407; x=1796712207;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=CdhTTadqmfS5sLvr74f0td8pYxn4tBrW2U8Qka+/aNOs1m626ebdHOIjKvv+Xrkyzi
         vHPzC+5xkDPC6v9F+oZcsCbwedUdl37Ry3nlgxQBqXgb4LFba7olxn49CO4VJjEx7gz3
         iTAytK/UblYsOZ9LZOXgYHeU/lBf2WJ/T+G7slFsqGNSM9XA3F5Ff68kJ5TY6RufwpN7
         sqmSCQjTatEuUNPufF99/VwQNKpey0BoaAn85yyWvXB8ggd7p1SP0fU+fCHp5mY2eSWk
         F8LNv8EZcSSywEtzainOPzNGlInY95Bbt8OMmstpfhJrLv91kSf7nbLZzD7buuUVw5lC
         LuEg==
X-Forwarded-Encrypted: i=1; AL+hErG3QeX0fMcvexwNSWeP/GqRpiukrgTc6/gjZXBALf+x+rCnet+JedTxuAHZ8YH9IpLGUbTQ8xVcCPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pSNCIET+7JNb+PoU2sKy8L53fP58An1/BJ2PPSqRhauXboHKr
	F+T26/CTc+oeSO5RThXDT/0qfrlmc2TmTk8Z13zA/3aVvAyZyS7fCL0O
X-Gm-Gg: AZFdTZfkRCx1yQB2XF1Y0Thl4HGgogU5wLwQb/+LgGMxd1WCOzGaj1dwZc8RvLQ4y34
	l+oforb25vKZQAEiNS08vVVzWQgomEu7MwK1wqmqDean0Jr+yCLOf7lwfnQ2JNdzHXrnWBKeWvz
	+cqCD8eAdakUKOlRhWKQv+c5S9imEgmxYWTpNiuLcfLHizIau91oq/YU64cWK+CD9gMMiTPzPwX
	gHyTMz1ELFgO/zwx4Qz+0ZSw2Q41cSx2imru2GipehGoy+H/Hqtr8GAV1b8r3h/E79Se2F3CMdz
	6b43HrrCdcQKL3abPzPuLJgenGijDirvNdcdKgQBqDUBs6qFqomPKerj9zwVmd2tF+zLlHy4fts
	Ec6zgg4h6Hbzx2P7PiWs8IYZRtAC6SRfI56LUvZhRcbUYrGAPZIZC9smSMiEWQKK1y1t2duisPv
	zxTur0G0BHZJlJtPBJ2Nkxu7rif+NsfofCcvo/97rqaK7PaLRnmnu4Mm60WgK5rh9jKhVx3Va8x
	0oZulXpBqfPo7uzVJXzYP6NX45rN12fNMEq63p0CM06t8ZIjNtrj7IGYanZaEDCW0yVTp3dJSkj
	UmGX86hjqiw4fE5OrHWtFZGN9w==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr6815990a91.63.1796107407283;
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm55808728a91.0.2026.11.30.22.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Date: Tue, 1 Dec 2026 14:43:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: =?utf-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>, 
	hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
Message-ID: <aw5r2RUIMrAfGTo9@inochi.infowork>
References: <20261130144132.619573-1-chenyou910331@gmail.com>
 <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>

On Tue, Dec 01, 2026 at 01:38:29PM +0800, 葉宸佑 wrote:
> On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> > - [High] usb: dwc2: missing Signed-off-by trailer in commit message
> >   above tearline
> 
> Right. I wrote the notes for Inochi into the commit message itself, so
> my Signed-off-by ended up below the "---" line and is dropped by git am.
> I will fix this in v2.
> 
> > - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
> >   DRD phy_set_mode()
> 
> This patch depends on Inochi's series [1]. Its patch 2/4 makes
> dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
> Without that series, skipping the HCD PHY setup leaves the PHY mode
> unset, so this patch must not be applied on its own. I only mentioned
> the dependency below the "---" line. In v2, I will state it in the
> commit message itself.
> 
> Greg, please do not apply this version.
> 
> Inochi, would you like to carry this patch in v2 of your series? That
> would keep the dependency in one place. Otherwise, I will send v2 of
> this patch on top of your v2 once it is out.
> 
> [1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Please treat it as a separated fix. This is a dangerous thing that
I have dropped in my patch. This semantic change needs some check
from DWC2 expert. As you know, the DWC3 has similar change, but it
is not merged.

Regards,
Inochi
