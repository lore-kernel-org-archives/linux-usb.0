Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664575;
	b=u1bfroHK0mnL0XiBPREgQV61Vzv2w1zXhTD7rfgbFTnHhGeWRs9em0ODPcXF6uPW3bwk
	 XhyznJxEGyDAKNA3lQz5J0Xf3k7AFx1E4CfVk49zwtjQYxER6ajbbR4hWZ0oCMPWOJkF6
	 j5HWJLNlGPcs1ltWspCT29PGKcvJ0uhHNKgkOhcKNMZTHnU5xG6nUCwBsrBNAC9TBvwAX
	 Vjm5veb0zNv97b+lQxYi1AEgYpD4m6u+ez7cYXMSNjejfFS2KMudTtUH0MXq0NU6whG/x
	 mPKBO+2YuDY1ReZmawDj6ltXufkbFZKaTqUmy47ojNJW3jfLbXiKJKDmIHGNZKn0n6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664575;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cvGJjXuJdo43tUwjf6Bg58buqn0kC6Ml5NeXfQtK2HQ=;
	b=tSikUF3PqZ7Wn2gUguJeA2xjOnrsdtevx8/k5sVg/u6yGwYhjLktKCsI5nBznKSMdmA0
	 iR189981rlPQdpvHWSo3LT4hOJH3wbhfJgR6AywmHXDU8W+0cMdLc2X2Oz8ToZ47fGoBu
	 +a4EP+xtzR2jf7gpIXNLvD5V44ZwPXd4tON6hBmJWTYm+eIVha0u44hbhN0+ji+t/LhwZ
	 OLA1h++SLV1qZAd5/JqgSblcl1uBZsNHot1FLxgi1h4r9fCKfsJGieqZcfR6bxRSQeMjV
	 LlAXUnSryac1G5xrCq5m+VMPf+G0EyAGHdqzC31tcOBsjmHALgvmQruV86+wOEUWuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gvh08Wtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584A3606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 17:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gvh08Wtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907BE1F00A04;
	Mon,  7 Dec 2026 17:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664574;
	bh=cvGJjXuJdo43tUwjf6Bg58buqn0kC6Ml5NeXfQtK2HQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gvh08WtqlesEKnwyR5oTir74+68CtuvEYHzsUbxD0GjYIuAKMT4+BINOhZxxu4NU5
	 Ko5/v2xNZ2wcB4E4lGyrM0Q5GBeW/51afeNJthVI4cAZ/75KbtvJWzHm/SvZtrlSEi
	 /iIaQ+dM70k1EBcfgkgmvpB6LytPGli43Q0/Fq1o0wk5RPayoGoT6oFOVGZMjQbTru
	 GHGlKZTMqim0LGD+xL1lcK9RFibHmXpgHFE1Kef004h4EW9Dmczn1ePIXa2XQScXvg
	 JOpy2xdeTmszhn+pfLG9w2BsW8dKgpGSMOSIuCmA02dgeIn5u89YSi7Urrubyvs9tX
	 yo6LjqhtLAIxg==
Message-ID: <af806c22-c61f-45e0-b89e-bae89549f627@kernel.org>
Date: Mon, 7 Dec 2026 11:29:33 -0600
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
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 =?UTF-8?Q?Achim_L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: linux-usb@vger.kernel.org
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de>
 <20261207064500.GI953667@black.igk.intel.com>
 <20261207065112.GK953667@black.igk.intel.com> <cwxUul9-QyWbapALEU1JKw@gmx.de>
 <20261207124755.GP953667@black.igk.intel.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261207124755.GP953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/7/26 06:47, Mika Westerberg wrote:
> Hi,
> 
> On Mon, Dec 07, 2026 at 09:00:48AM +0100, Achim Löbbert wrote:
>> Hi Mika,
>>
>> On Monday, 7. December 2026 07:51:12 CET Mika Westerberg wrote:
>>> On Mon, Dec 07, 2026 at 07:45:00AM +0100, Mika Westerberg wrote:
>>>> Yes, I checked your dmesg and at least from TB/USB4 perspective the
>>>> tunnels
>>>> are up and working and it can see GFX reading DPRX caps.
>>>>
>>>> So I think this patch is fine to go out. We are in -rc6 so I think we can
>>>> make this one still for v7.5, let's see. I'll send it out this week.
>>>
>>> I CC'd you another ASM thread where the problem went away with FW upgrade.
>>> Can you please check if you have FW upgrade available and if yes, if it
>>> solves the issue.
>>
>> thanks for the info. That other thread exactly describes my issue.
>>
>> ASM4242 FW upgrade would be part of the BIOS update, I assume. According to
>> https://www.gigabyte.com/Motherboard/X870-AORUS-ELITE-WIFI7-ICE-rev-10-11/
>> support#Support-Bios
>>
>> latest BIOS F13e as of Oct 18, 2026 is already installed here because my hope
>> was that it might fix the issue, which it did not. I also tried many
>> combinations of BIOS settings without success before starting this thread.
>>
>> Current ASM4242 version here seems a older as mentioned in the other thread:
>> $ cat /sys/bus/thunderbolt/devices/0-0/device_name
>> ASM4242
>> $ cat /sys/bus/thunderbolt/devices/0-0/nvm_version
>> 200011.240521
>>
>> I am not aware of a possibility to update ASM4242 independently of the MoBo
>> BIOS. Updating from unofficial sources introduces the risk to brick the board.
> 
> Right, I don't recommend that either.
> 
> Sometimes it takes some time for the OEM to take the update to their BIOS
> image, sometimes the don't do it at all. If the latter happens then we do
> not have much of a choise except add the hack^Hchange to the kernel. I
> tried it on my side on Intel and that worked fine so there should be no bad
> side-effects.

Given we don't have support for natively applying the NVM update in the 
kernel on ASMedia like we do for Intel, I would say it's generally going 
to be pretty painful for this update to go out.  IE BIOS is the only 
method to update.

IE if there is production hardware with this problem and the vendor 
doesn't actively provide BIOS updates I think we need to take the change.

At least the change itself looks uncontroversial.
