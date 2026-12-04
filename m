Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358124;
	b=NZbhxjJUMXHN12jogD/Y/zLIbtFfRjLDJFcVwdUHngPqTnmh4VyPjc0ZDNTmL2bPcEJb
	 RoS8kMloHfTxTF5fOzzJb0qC4h4yMwtkjU+tvoZKHsG30dbWd1xOU0dwb4yNc5s+Cl+4j
	 JUJn7QuSWdl7ILuR7sG7iRvrJTnR1Ee20psWv/WzneODYSskJ/iknsqevpZ9Fsp0kwRvg
	 Lm8/GIguLJVE8Yci1nZaTV2MNVLrN6g/c+LcBl5IwkFIzvMaFX7piAfYwX3PzQnYUD6tH
	 tPOWFpcfFJfs0i5WdSol4U++VydwFGh7vVdt4NtlXW/rdxJn8tTwiv7MXNk4ZtbjrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358124;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ESZTnbEwrfcqU0Ev9Wmyrr+3me1p29j8r/Xt4mvv/I=;
	b=rZnjQnkB+u4jlzlVRP/8Z9kudf7xWFwwvEwQO1cmXkaE32dBWOHO43Xe3jmZFk7LUmbk
	 45iOYYlfvr4+vNubbssGrn92JKADbZQIQ9zDThJ311gzo8Qf2QR3MIakt4E89NtWuhPe9
	 xvWB0oBE0wpHvYsShywtu9E+xMC1L6s8KQriJ5u1f13UANP0CQFhh44VK1ZerykNw30FV
	 2KGhK/4jVOAqxKh8HT8d6sgYRFWU33LdiiaWAqgtZxmoPx0thsGyYLUsaleknxPDjXFAO
	 JHq+oxpQgsYBAZLNfCc/3VjiFGsscPZtyl+xjPWqV5DeZFAbkcy/0Lst/BwHU4jVbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ifDKG86O;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420CE606A683
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 04:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420CE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ifDKG86O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796358120; bh=3ESZTnbEwrfcqU0Ev9Wmyrr+3me1p29j8r/Xt4mvv/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ifDKG86OMs84R/ZZL17UlEksz9mivOAxay8zGxAEJ1SiwvjnXWTFMPEo0E90TsWbG
	 TXDYjtdJLYs9D6eIHoihOyVojMApCd/heecPBH1P5ildLIe9AqM5gHKL2yn+FvmwIm
	 teBArYASQq2VxE4kX3rMh5uaUj3eUj7PgFw/8Xe8=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 57AAD6E9; Fri, 04 Dec 2026 12:21:58 +0800
X-QQ-mid: xmsmtpt1796358118thydfcbeg
Message-ID: <tencent_7BDFB140C96F352DE2CE8A094C9CB81F4B0A@qq.com>
X-QQ-XMAILINFO: NmYPxqSo4aXvjEoQl1w/CZnQf67A/uovGH6h+xylF6Y1hTwVOXBzbyhfzYDg81
	 d1j06ey4r4wAIpt1tHgKJtnLRdv0oOwRezogZdOgmy8Yr3HZbTfTWAF7r2kEO8TIhqulsuA+QqxW
	 c7dtrB+Y5dTNxAyFzg1w2v3CIUXS2TYUlerbYH+8A444gNcbq4BT16uSeGiZQg40i+LUR7SlUWhK
	 1if5zzvK2AFbidtu+4M8Hnd7Bjlf8BceFqWaU14z+lj9muwlOghyqTyijBYPkcO5Z0jA5fFdRazo
	 RQIMzeMI1F7Oji9RSIBzI6uaWSvV+S5s5xtv6S2ZN0mSWQdtG0mvdl9yxekm1/4hutfssC/CjknY
	 hO4kayeyzFt3pHZmrrIq+tKIObGniDX0Rr5eR1I1DZukyrNj5pmfRmSON9jVSlOpbd6vDws5+Mx2
	 IOoLKQZ04rasZCa9oy1n1sy5jRr/lROfHC4LtmxEXmI0AwkP3JNrXa9yQW9wew+QTBMqFhP07meZ
	 GOGvDjxMZty7BvStruNmNkhR5rmOkFX/v7q/OCxiQBSdTBMUg57rENLKJLzqMtuXJPmKvJ9po5cS
	 UbXvl1wcKaMzSVdvKuv0llJ6yasUvvimSS0TyDzyHSF13zx1m3LC6luLrYbRzEdnEUeJE2HAbBF0
	 niApKdgmF8Su/Mv9jWjmX2LVx+HCaeNmjOwrVpDxN738/RsfOxigzrpJafxzKWie7ZQv8HXX4942
	 zEVaxpn8lcn+YMw7OQEgSqHfNnVxygDhe+5Okz6hrTEOmXwOkzcDUV5yJ0aLHcUYlJiDnUhJokna
	 C17e7yWCKXXyDv5MU+gNkh8M77b1ADrFF37juwlOZrN1dNSKFSEseq2SN2fNLqDaPaLM/ae19Ne2
	 0BmLOQo+Cci6fIIDXtG9fM+rzelwiXfkCGgVT8i2F5cDBWdY/OGlMLsGyELDaDqte5nttKWaQRo3
	 rRYP+Ty0eBdsJJjhzFY9xd+ulCNqW0nrkXJxCz6jfDprEdjk+0KefpfJJ6AxdsfgCyIhHTq4SRfj
	 +hoXG38BFcWfNBMWOG2KlGhI97/304WU3fRu1PVQepn5GvbP4Ir0MiE4NZ8N+ASkDXw189jg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	syzbot+592c653b056459925299@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: uac1_legacy: fix double-close of sound device files
Date: Fri,  4 Dec 2026 12:21:58 +0800
X-OQ-MSGID: <20261204042158.840155-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120350-turbine-dividend-01a7@gregkh>
References: <tencent_574ADC21A5DB586EE40F9BE6714DC5382609@qq.com> <2026120350-turbine-dividend-01a7@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Greg,

Please drop this patch.

It turns out commit ba4bbac98e65c ("usb: gadget: f_uac1_legacy: fix
double close of the ALSA devices") by Vasileios Almpanis, already in
your tree, fixes the same root cause for a sibling syzbot instance
(extid df868600fe111c5ff79f): it makes gaudio_close_snd_dev()
idempotent by clearing the filp/substream/card pointers after each
close, and the bind failure path now resets audio_opts->bound only
when that bind actually opened the devices. That fully covers the
double-close window this patch addressed, and my syzbot dashboard
instance is already marked "Patched".

I based v2 on 7.4-rc4, which predates that commit, and missed it
during the overlap check. Sorry for the noise, and thanks for taking
the time to look at it.

Best regards,
Shuai Liu

