Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072294;
	b=3ukW/N6JWmSVDVgE/3kahSKhqdPfblT1/KilhZpzma6XYMENwtz5ucxxHnpPELTaAJ7A
	 2iw2ixUGMsZxr9oiWw51T1XHlsb2S/VG38QdUUYTszDb1rYS2v6sAiRm8JC4xhrpukAGu
	 nyt4Yj0WOJJn8kmR/lpZDYpx2PaXyGyph9L7oASjbXVRB2RKbSJVBOSzbEJbtKCnx9yk9
	 w33NP1siem7P7B3cQuTY6yTHiY1mmzrEkvPINqUrzzWjmSiI9lMpZnIvxLMtXuHF+Um2a
	 xsijO4wmsT5Pe0HVB4Gz8YtKOdhSyOooe70m1KkjhhcJX1YbW5T6TwnI9MIdnZqBKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072294;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QylcS8x8KEEUHogqCoYEvGtog3EX8c7WZd4b4Kzdmvc=;
	b=gZqLvbY6IUZnpm9qOx8XMJS19Q0XETx1BqzoTZv+0fsFLgQLTq4XLz1RzGo7x878UMOA
	 9XhGVLosj3vvENzL9i9FTTD3UOe5ERHARuU1PKRsqMf6KmU4ik6uNczphSbWB0mFhjpuV
	 UPo3+t1s+qsv1mSxlzy3nFvWbptrq9m1AOung/nlvAnp4eyY/R25cPbeX4PMJD5Cj1naT
	 /BS1Z3Ae8CEcmBjoz56y/UWRABtxk2wtOr0X021IkNnn/WQkNGuLkzUStkoj3PGt5fvIV
	 ZWb7RiBEZDE8Iy7baH9aB+bniw9WnBqEZKgqgVTCW4BXMPPnVp2DbbkCVX7FaFGtwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EJep9uFD;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B7E606A329
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EJep9uFD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797072289;
	bh=QylcS8x8KEEUHogqCoYEvGtog3EX8c7WZd4b4Kzdmvc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EJep9uFDcELQI11LqENhEsVkxcpq2u+p40AlGWso1DWsS/IqVegiEWvoJBJsExG++
	 bXHYO+XpXYZJ2NTvnKsvOMPPrBwRagV2DFeP2oGr9tl5kGE2o3Kshwz+ziYxvIFBI7
	 E7wo9NKO3oCD/XHW9GKnDjR5Yn2HZqQ/Zp2DBpEs=
Received: from [198.18.0.1] ([2001:da8:283:c003:e18f:550e:9f18:4e37])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B2E2800C; Sat, 12 Dec 2026 18:44:46 +0800
X-QQ-mid: xmsmtpt1797072286tjv37ehco
Message-ID: <tencent_B04AA745141E7B8047288EEA671D3206CC05@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+t80MrQRNajCweDl+eFDdOS+WvcEzVxeuDFGwRSp/SmHe09b4v7
	 hovePbceUpjF2i+xRU2TOJe+eZZQHAKBVZUPILbhXNNPQe41+8MBfG6EfSlUXXiloTINfcAoYfJk
	 Ajm+D+dbho/tMCo/bOBCAa1dNOUPjrICM/gq9RVH72lmGQq3ImbiBSdwmj/rbP0LBXWeFmQGPZvn
	 td1w846CaBARE211mzagb2zn5TxsM1T/u2yI/kAJyyY3m/aXTwtbavtKAN4CKi0BU0a9cJovirpj
	 NaHKo0EqLvr6N/Y5bQP3C14YYNCqTQuscuuJON5V9gQ8T8S+2ev8meSZoJ6CthoCqxxZtdqTNGhF
	 fcl8xAn9Oq+XgYcOMvKwk2K280k2XKIe+2sRXuj0f3NuVsbUEMFx7loV0Qx8LsFbgvaqlJ3ZO8hQ
	 XxTotobe7sTb3LsXoHb2FmIUD7bGbXeKwFsROdXjsJut4DwWoGPIPefuuFNj9sCQPfaG/TGNygHU
	 ad/h15LfCt0YqP9fabA4NZnaF8l6SdsU+pQb2/D/vAJf9Vx/g4UOZaiCdEcKGqSowpAdRwfe7EfJ
	 ERLc4VgKREsP33Okpc6nmEryt4Eu01cGCndaoOPYRkqN8bcoPY5XZj35znxdZ1ltvhPaB4yo/3a6
	 /DX5Iqf9bH3VMhxA/6MVmOJqrCusn3p3hozD1Dqvklf1/f/fcBqMbkBcpVp3wOmrK+AnjYwIcZOv
	 cPnCmcqvhD1POnb2otfIJG0WP1wRiB/yFi3rebg7z3gz6ZTkmYrxpDIeRAUFLXuR/Gz2OLd/sUGR
	 eO3RdUeKYyD2v4Qk6UFyqjtjqEoZzQz2lDJxMTENFI4ztty9nR/O3H45+wOqI5KkjEjH29aJkfwB
	 fXcCkxWAe7jiuD3FXBg+9bF1+/x3opSqy1hTmWPJAKrG3fqP/iKCeTOnrgqF4/wQLC5x/CL7VMUH
	 KZt71aDcTquxa1MJ6D7yMkrMLOW5o5rBjzcXZmTW26PswFdY65mGoyOise9j/yUZP8x9isbSFZTB
	 C9wywFJ7N5CxfC5S5qAlyoZI8/nKtREHTwLQ8TqP1gTV+Y0biw/JV6+38y1ddyZqRCzW0wr1de/k
	 F6cZhPgbaJKZVLN0Y=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-OQ-MSGID: <8ea1bf69-0bdd-4dd3-94eb-eb494fea7184@foxmail.com>
Date: Sat, 12 Dec 2026 18:44:44 +0800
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
Subject: Re: [PATCH] usb: typec: tipd: disable polling on probe failure
To: Dan Carpenter <error27@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, a-govindraju@ti.com,
 rogerq@kernel.org, radhey.shyam.pandey@amd.com, sven@kernel.org,
 ethantidmore06@gmail.com, marian.c.rotariu@gmail.com
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
 <ax0fmBcws5hfstzR@stanley.mountain>
From: Cheng Lingfei <chenglingfei@foxmail.com>
In-Reply-To: <ax0fmBcws5hfstzR@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 6:19 PM, Dan Carpenter wrote:
> On Sat, Dec 12, 2026 at 03:28:31AM +0000, Lingfei Cheng wrote:
>> If the connect callback fails, tps6598x_probe() logs the error but
>> continues with interrupt setup. In polling mode, it queues tps->wq_poll
>> and then jumps to err_disconnect because ret still holds the error.
>> This leaves the work queued, so tps6598x_poll_work() can run after
>> devres has freed the driver data.
>>
>> Call disable_delayed_work_sync() before jumping to err_disconnect to
>> cancel pending work and wait for any running poll to finish. Guard the
>> call with !client->irq because only polling mode initializes the work.
>>
>> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
>> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
>> ---
>>
>> Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled and a
>> simulated I2C device. KASAN reported the use-after-free in three
>> separate runs with the original driver. With the patch, probe still
>> failed as expected, but KASAN produced no such report.
>>
>> BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
>> Read of size 8 at addr ffff8880131eb8e8 by task kworker/u8:0/13
>> Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
>> Call Trace:
>>   __asan_load8+0x94/0x100
>>   regmap_raw_read+0xa4/0x8c0
>>   tps6598x_block_read+0x12b/0x200 [tps6598x]
>>   tps6598x_interrupt+0xf1/0x540 [tps6598x]
>>   tps6598x_poll_work+0x4a/0xc0 [tps6598x]
>>
> 
> Include this stack trace in the commit message.
> 

Thanks, I'll move it into the commit message in v3.

> You resent a fixed version of this...  My guess is Sashiko responded.

Yes, Sashiko pointed out that v1 still failed probe in polling
mode after a connect error. I addressed that in v2.

> I hate that I can't see Sashiko responses without looking them up in
> my browser.  :(
> 
> regards,
> dan carpenter


-- 
Best regards,
Lingfei Cheng

