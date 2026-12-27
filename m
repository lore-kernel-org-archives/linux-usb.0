Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363350;
	b=WJ+zdQlyM4ZbmBmFqXgk8Zs0ha8OBOMHmy/rQUgYw0+oRAMdx/L4akGCmim1gFF+lNtX
	 jEwrwYBT4KqV/c1D5pLjU4TwdmREovoyHwEJgzTnx5v3qYQy/knoX2Rklkf5YTOBx57bt
	 DOL1XVPcEeEYuOribk6zyhcHwsqCkUEY31Y+ZkuuH9My9OVUVwgZ8U+hFE7/KoVCDaXUI
	 LCGfkJh6SqULIobiLWJ1t7sg3jutnQ7LtR69C+B2rfaAfuRCA9g0yQxnPQ6R1Y82ZM0pE
	 /nsVE9soNW+n1Jkj5uknMe3nYwfrw4s7a7WMt7pq/4un53REqnhqn/n2O0HhDyJoTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363350;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ibz73QaZApJiNl7hSybnW/3vwHKRrj7t123VZN395P8=;
	b=2jJ0+LGS6Bz4VHMOd2qJ28b/GsOtZJ2ypZOVGZLvLkcnvs5bHcs3cTD10qAgQ/MISwYk
	 ho0SuUayFtKK+xuR6pL7RtqmQuLcHT6Q3MCOMAAfVMaEVlESXZm/FPIORxNzsaxKsgkQZ
	 mC3hPVGU1pow57U04gDWPT7xGcsxsg32/8W/DqXwZikyRtO9PKjw0in9f8Cwfk7uD+2jS
	 gJaQfx8laDuodKv3O9iwS9p3BEIOESjnxcOU0Qp1pIc1wMLgVtali8si6ev8fbacOt36A
	 Oce9OFUo+ybWEJlVdVwLkHtfsyw6wKqIv7xLej8neD1eYOYQ1N1Kj7IEqKPDaFjyAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am2sywz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57F6606A31A;
	Sun, 27 Dec 2026 09:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am2sywz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D88F1F000D9;
	Sun, 27 Dec 2026 09:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798363350;
	bh=Ibz73QaZApJiNl7hSybnW/3vwHKRrj7t123VZN395P8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=am2sywz53pFQ4xlLU2SflZwIYG+cex87mrn876IuPqwIE8Ve1Ac6MC2vRfdRRWVpG
	 G+BwdgATCwlFma/4CLqQeEAbnqc2xdjTi33jgdmJlAQwWknFKIOHHnsSOC7RGntuXe
	 o3A8m4JbREmpnYecrkE9gG76uE0OO+A7nhxpn9zvjqODcGprpJjdXBAD25lXPL9YIg
	 Ic9ZJTRURJz03R01w8rylx8ry2pa4dVuR2lcqDCbjz5WhCCEkGXChAVIgW4OeSQiha
	 ovxG8zBdadVJ9HQF8bAq5z9HeN5Mprtf8iw1j/QGvKUrNmyhkvQoczsEGOLye3R5rn
	 4x+VQwjJ8p/zg==
Message-ID: <828a1ed0-8262-41f9-9f72-96acb63d350a@kernel.org>
Date: Sun, 27 Dec 2026 09:22:25 +0000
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
Subject: Re: [PATCH] usb: typec: tipd: Clear interrupts first for TPS25750
To: Luyao Bai <bailuyao1997@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Abdel Alkuor <abdelalkuor@geotab.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223163111.3461329-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20261223163111.3461329-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 23.12.26 17:31, Luyao Bai wrote:
> tps25750_interrupt() reads INT_EVENT1, reads the status registers,
> handles the plug event and only then writes the events back to
> INT_CLEAR1. An event that occurs again between the read and the clear is
> cleared without being handled: if the plug is removed right after the
> handler has registered it, no plug event is left pending and the partner
> stays registered with nothing plugged in.
> 
> Commit be5ae730ffa6 ("usb: typec: tipd: Clear interrupts first") fixed
> this in cd321x_interrupt() and tps6598x_interrupt() but missed
> tps25750_interrupt(). Clear the interrupts right after reading them
> here too.
> 
> This was found with a static analysis script. The hit was then checked
> by an AI code review agent, and I confirmed it by reading the code.
> 
> Reproduced in QEMU with a test module that emulates the TPS25750
> registers on a software I2C adapter and removes the plug right after the
> handler has read the STATUS register: the partner stayed registered in 5
> of 5 rounds without this patch and was unregistered in 5 of 5 with it.
> 
> Fixes: 7e7a3c815d22 ("USB: typec: tps6598x: Add TPS25750 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> ---

Acked-by: Sven Peter <sven@kernel.org>


Best,


Sven


