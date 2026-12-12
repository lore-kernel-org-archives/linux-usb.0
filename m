Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089308;
	b=DAr0oIk8Oe1rvjARHeljY0Rki/di5kKTAQVywL2INO07gG7XCJU0iwj4mEsXQoPTfS+w
	 i3+F/vFPSBEBZIfILZBTiIRaLRTxbu5471Lc6/zuTgPglAnFWRmaO/uoyFgLPtgKEDudu
	 lBCMV4V6c3Wnxe0yvCf13kzG6lyq7OUZFw40A3RJwxcSxLmM8GLer3HuCNAbs4+Xv4qEU
	 mMI9eBQtXJyltoJkVXb+ueaFZJLNORzv3as1DGA3qZcZk+Pd6MHWp/iUhslqUljSKo4fk
	 F2tfHJe9OhacesZT4m4wtOunZh0d3ihkSMmkH5BVayimBYiDMgtcnj1XWtI5NtSF6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089308;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FdJUH8gVyrlcol6uVupjp5+ku2dacZlUBBblQJUVqeM=;
	b=eye+JPY3VhZn0hQ5qSyZW0Ossri2XEt8vNYUieET2ljHRXVjbn2jHfWxkYvM2a2BmYM9
	 aF5Nn7J3jV58p9txOYqchlSUd8Z1Y2nzVw9KeS/BHAz5ytgF2qBRyvnNSFaYhbHsQQERT
	 kfgl8hTEFs51csFYLns9tbZkKJu0y+x5P/wD6d0Li/EbzGoFrfuPCVzf6LH40SwAgbX0D
	 890iMhfs7n3J/FCa/64WmcX7uc8X1Q0X8HJARRqBYSwrHrtIFIxzgSLq/TMbk9NSO0Xbw
	 h9yVtVXaInMPX/dmyp5KlJVpHuK/kIa4j1tW0qUWXYoBP2Hx8mH3CteSGFdJvxslvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOuS01Bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C39F606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOuS01Bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7AB1F00936;
	Sat, 12 Dec 2026 15:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089307;
	bh=FdJUH8gVyrlcol6uVupjp5+ku2dacZlUBBblQJUVqeM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aOuS01Blm8Z1KR7NsILpc2InmFX5C3Q/AxXR3QF9WNG8Ucl43OXjFc2CjUar+wHSM
	 4RCc1MWxe3Xg+3j28hnk9IeFmxcBwxZiKdF6Ru1yURcY9EAkaHdWLmYyqlwqRDe98H
	 rPhcbyNB9qdsIx+HaQMB2g1/zlROOxWXQ78iOS7RZ8Xabww3MZ6r8IWM2Cer01i7aC
	 Nq0rCZIrkNgF2qLp4uxSLZxL32t4CoZsXOTj8OVqS7tURD2Uc+0cHJUhiKfnwl9TWs
	 m3zFnSaDkxSfljm3o9Jd/wf9/wkig2i3NW9c3v7IpIQfBGeqBdAFMexD2o5M6enpO7
	 C1tpHbZ/ejHTA==
Message-ID: <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
Date: Sat, 12 Dec 2026 09:28:21 -0600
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Content-Language: en-US
To: Philipp Plocke <philipp.plocke@delta4.net>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/26 08:55, Philipp Plocke wrote:
> Hi Mario,
> 
> thanks for the patch. I tested it on top of v7.4-rc6 on the affected
> machine (ASUS TUF GAMING B550-PLUS, the board mentioned in your commit
> message). Unfortunately it does not help here:
> 
>    Run  Action    Result                        Reset reason
>    ---  --------  ----------------------------  ------------
>    M1   poweroff  resets and boots again        0x00200800
>    M2   poweroff  resets and boots again        0x00200800
>    M3   reboot    normal reboot                 0x00080800
> 
> (0x00200800 = "ACPI power state transition occurred",
>   0x00080800 = "software wrote 0x6 to reset control register 0xCF9")
> 
> Boot and USB are fine with the patch: all three xHCI controllers
> (01:00.0, 06:00.3, 06:00.4) come up and all USB devices are present.
> 
> So the result is the same as with plain v7.4-rc6. Reverting the 6.12.y
> backport 1ea683080998 on top of 6.12.120 did fix it here (two clean
> power-offs, see my first report), and so does unbinding only the
> chipset controller 0000:01:00.0 before poweroff.
> 
> I can test a revert of 555040535119 on top of v7.4-rc6, or any other
> patch or debug build, if that helps.
> 
> Thanks,
> Philipp

Can you try turning off "wakeup" in sysfs on all your XHCI controllers? 
Does this help?
