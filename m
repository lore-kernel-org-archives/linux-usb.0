Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923404;
	b=saCBMrbYFCeWWCpWxqm7jyYsIKs+f2VptC/XoTHIUMmoPavqiimfRc2vOJQ50G9g43OB
	 9cavIPKTHzU/PxJvLfP9TBYSAFL7wiyZ1EBcrmgZjX1WgP6WjUo7kkEn+tXX6eGSVVQ3Z
	 nXH5gKtDwCgy07GNmamtsocMtgUWOU7Gtk1n2tRm1QG0eicm3UH/pxjOsA858fZamzAuF
	 rg6tGA5curApx8WAxTemQlcrVci7u6ipdxDjL4uNYvWO3bjDdl2WMIOHo1qv2iU9HCxIA
	 cic6gCK2T0KSt6x/rb9W9EQsQij21LgosFAIoU3LisLMG6TYJ6LsuMbiBU+hwYwUnAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923404;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hBfuVaTnEmPjAUJ2lNEMTYNPAladq1B4ai9XwmzIsQE=;
	b=XngOq29ucIqBmvddzaPdpL4t5CjE7BCDRAaIJDYjKpKFZxZRl1nodR1ufzmVYbucaEVM
	 JnYmfBwgzZxDyjpwzKs5VvXHqYK9mBGy1chEFh78NxrD8VUn808im1yGfV3fziC1XAeLC
	 G36c6jAaWlaNVCSMvT1eCfcDEKSGtCn1HphBpksH/kCPXdV1gObuaunxv5fbLyLoCGQxN
	 MjqRH83cdmYt40aQtntrLPU4/1F3v2wJnoYFXjW77OYxwEkUj2wEy5ROQZfvrBgGM4vk9
	 LucO8wYHd5X5rkGa11pYZbTRkDG+WVPwtfDIrwhKjpLbNyOtisg332811iSIPRnZIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aq9/urGW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B9606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 03:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aq9/urGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1A61F000C1;
	Sun, 29 Nov 2026 03:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795923404;
	bh=hBfuVaTnEmPjAUJ2lNEMTYNPAladq1B4ai9XwmzIsQE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aq9/urGWcn01m6OnedQFYxaiF8/lrKBL9LOSB0PnQwu/BSBKdHaa1Hc0csS85HXjf
	 nC6dlg1KIF/at5BvQKEEDbeVitgdtVQ2lwaY+TG6b+ohPcS09wovoFsSAEsIGxGV5f
	 ddj8MQYvxVUp+cx9tuVRushmHvVw211OBPtK7GRSPNPdyUm5rUDnBLwxWkLlBjRoW8
	 zxpytIljkZU9zA72UWXg8F/GpV9ZZJiIz0KrmEcsR83W11eDai1mzw65HNoIsewCsc
	 YNrIqCyVgE/xKXuh2dXRZRKQ/IRwsF8vcSn9dtrlyhN2E4jGTRZcCAkPBkuUB4T00H
	 2imUF0Uc0EoVQ==
Message-ID: <af5f9b79-5386-4d0f-af10-d903f91c3c95@kernel.org>
Date: Sat, 28 Nov 2026 21:36:45 -0600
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
Subject: Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Content-Language: en-US
To: =?UTF-8?Q?Achim_L=C3=B6bbert?= <aloebbert@gmx.de>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: linux-usb@vger.kernel.org
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <bnvmvVhIQ2O8wiVp9S1lyw@gmx.de>
 <20261127053524.GC953667@black.igk.intel.com> <k7uRJRaAQqmUmtg0ECqwWg@gmx.de>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <k7uRJRaAQqmUmtg0ECqwWg@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/27/26 12:13, Achim Löbbert wrote:
> On Friday, 27. November 2026 06:35:24 CET Mika Westerberg wrote:
>> Hi,
>>
>>  From the dmesg you shared, the DP tunnel is up an running (you can also see
>> that from by running tbtunnels from [1]). Why the graphics driver is not
>> showing anything is beyond me. Depending on userspace, you may need to
>> enable the outputs via xrandr.
>>
>> [1] https://github.com/intel/tbtools
> 
> Hi Mika,
> many thanks for the tbtools, which I were not aware of until now.
> Just installed them and now I have a much more detailed view on my USB4 setup
> which should enable me to debug the issue locally. In case of success I will
> report back here.
> 
> BR, Achim

A few ideas.

1) Can you force a modeset after resume?  You can do this with a CLI 
tool like modetest if you don't have a drm master running.  Or you can 
do it from your compositor (like kwin or mutter).

If a modeset makes it work I'd guess we're missing an HPD event to 
trigger all the GPU driver actions.  Maybe at the end of 
tb_add_dp_resources()?  Or right after where it was placed in 
tb_restore_children()?  Not sure.

2) I guess I would say try drm.debug=0x106 and then let's see what 
events show up during the resume cycle to confirm this too.

