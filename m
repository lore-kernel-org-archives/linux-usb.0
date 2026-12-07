Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636338;
	b=GEykTwZpQ/VEsPhAOCeBT/GsUDY+wmtlymuDFQu4auynQjA30WxNWpFJq05WcQAk/x1T
	 k0krwYf+tCvrOsCJXyfa8JSkpPzn7fI0ZEaYKbHJiR0tSOmHrJ3YEg2pQhVF4c8twn2TN
	 CL29XVMfTf+J/UQI5gM1YZL3QIz1zQyyje3WUBzqrMZck4rbyLMjrh/35n+lP4LqgZfYC
	 NBNRFLxSIomEtrlEto149cHwtfk+ghmJrRUy1JzilC9PX02R3sKcbaDbJvls8ftcoZJrB
	 StwfY3Q3KJSxV9FBgGlOzgsxT9Ey4fc56yCxErFm2ACp+e8c9oRnyXQWwVjNKwja4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
	b=aY8X/Q4pBCviv2bnIm0kOpH2eZOcq5jvSWvqLt9pZUvApb31BRZafa/LNHPtar2pJeWD
	 Cnosn3NAggFGTMv4FCztyAqv2JKivSRYYot54y2V+rTHRNbd46QQAxz4HZhWdieJcr+4t
	 rvqCTWwYcVHj1ErDUaOxIUMNUAtqD35uHUfvqdbc1t+nnfZ5EGP31ygRRXGGqlfKWkjm/
	 VE3O8b314ZBVFF3KG/XZgQM/ln7l6kSwMz70N88iV0LHWAsYxexF4gBroRMoXoHph0pSg
	 bFt0KRCI4efNm3Nsx2VEBVu6pr9L1PnYFLjNFwUwxvQzlqfWT5wNcueocgzwhKIsG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2TvFdo;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A58C606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 09:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A58C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2TvFdo
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso9900a91.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636338; x=1797241138; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
        b=hF2TvFdoG2YGvsWdoLliTWXbIqqeElTy2p+J+BwoTkXy5ZO5hgc2/zqhLmZbteqKPC
         N6G8DkDApRlRf/IM61RlOdHt3s0ep40LNqfYzBGAt+9xco92ZY49FZr0iBSmLEjoQ4bC
         WDrkuzffqJs5vh3d3wo6OY8nGLoRjIEjd6M2lsP5ZUdJOIDlfbz5apTrs56FlfhCeZA6
         Iw7OhDDUI0SxF4Ou++nZLUhmLc9ZUFvIBuLuvVc+D2oqo6PrY6W8U8UatZLr7Oi84NFP
         3H2JX+wecy8rE/cihknei3TF1LdM6UBWBRsUpQ2W9kZ4XCL57fnRJkF2yJDIv7rjgcLU
         dUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636338; x=1797241138;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
        b=0bjzD1yzY1Fgqh1uRTQvK8fqG3kNvYWkMvzuM8+KTsfCdTR8BSARjfC4FO99ef5YUZ
         gu0G+WB23gszkq/+/ObrjM0uIBde+5YndIEw9QwUzloOAa8NgyB6Zfrt0UMZw7NqkvDF
         3V/0u7lOWyJJ6wF7kaO+YjnQb1yfMAJ7zAmfnI6PXpaAVsg5pxG13mVZJPCLaYQSBQjk
         0q1h+k8LgXaCJoWgzUmxGD3UxdrDbjjbQPnN5DWgywOrZtqFhyDTmmy6IANxTCjSJeGt
         RYF3lHRcbfKvWB8Abs3VTjzlGTTtk6SmBgcQJ/VZh+ueYosFMryZdyaq6pjLGInNoUUM
         sLuQ==
X-Forwarded-Encrypted: i=1; AL+hErFxlZVuXI37iUnL0p37OJr/JXra31VK//01bfZtt+7H6JEr3s2OtNqpCLX31mfNaImO8mSTshFdhMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsJKlX1emcn2h2YqQxdSJ0CqPz0+1ib2N6H3bjzC+RWR/yN3cu
	YOcGYPq42Aqz5uk/D3ajdiZLJGRb970Xc81N2d+q3H8rUuD+KBCcIqg=
X-Gm-Gg: AZFdTZcsRlolw9tF4+7ZOm85MS8cv6J77XvvQY8KJqnW8Zy9iUK+ryvzVyfJIHfH/Eg
	O1sqgBTxRnNjrhMNGW2M8G4BOQXbm5Nwxz3pxhPhzupIFiiO2q7RSKZa3Jno++bP/yys7SRDGJP
	Do9QgOMpJAfD+BmEHkLjhLdA8qTlGnoFWf97x+rbdakpx1SvXhTVOwPiHt/u57iQjWUIILHJuBD
	xXaOaMcXQ2r+KAU2mhT9GtFAeqEanImqjcIyz6uuoXMJsd/9hFUTX40HpfrxT6ik65DcMITKuAq
	oYDy2blyQkLhKPL6z2PpEfGZhAd1TqaQ6sUI2+8Vg3I86PYVYpEWhEtZR0nFHZMcR76QCbEdIPb
	mreOeQVxI3iWhoeW0iPeghrdDJKD3AKSRTorvHkRtUC0GTVdd7uQZ2NFhrVXBNc2T7JHhh5oKK4
	qgDXq4iZ83E1IIqH7uWcXb0F2zaCuXl2ud/rdRIRETbxWNWn8Jncu+eiPaRcIc+VXTwVOBc6C1N
	8BFSqwb+Q52mZR0ujsAEM860QAHgEgFfV6/8gIhmSIpYtpc4ks2A6H71N3ESZkzLiZHvVdh0cbM
	Pk6qKaLO6qDxMkwST8YQajZuhaGei6gBIpnN/t1hdNqQ0W3OqriKWdFcF1Rrj5p+4HD/SRJHtlj
	227fs
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr9369350a91.27.1796636337636;
        Mon, 07 Dec 2026 01:38:57 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-94-41-109.us-west-2.compute.amazonaws.com. [35.94.41.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de135933f6sm5343478b3a.50.2026.12.07.01.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:38:57 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,sashal@kernel.org,linux-usb@vger.kernel.org
Subject: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Mon, 07 Dec 2026 11:38:56 +0200
Message-ID: <179663633694.1167.1315164612529986188@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Commit de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track
BOT command kref") is in mainline since v6.14 and is in no stable tree.
Please consider picking it up for linux-6.12.y and linux-6.6.y.

Why it should be applied:

The BOT command path in f_tcm submits its command with flags 0, so the
target core keeps no reference for the fabric. For a read command the
core's completion queues the data phase and drops the last reference in the
same pass:

  target_complete_ok_work()
    usbg_send_read_response()   queues the data request, buf = cmd->data_buf
    target_put_sess_cmd()       refcount reaches zero
      usbg_release_cmd()        kfree(cmd->data_buf)

The request is still queued on the IN endpoint when its buffer is freed.
The commit adds TARGET_SCF_ACK_KREF to that submit, which is what the UAS
path in the same file already does, so the fabric holds the reference until
the status phase completes.

Reproduced on vanilla linux-6.12.y at
9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4 (kernel 6.12.121) with a KASAN
build and dummy_hcd: a host that binds usb-storage to the BOT interface and
sends a plain INQUIRY during enumeration produces

  BUG: KASAN: slab-use-after-free in dummy_timer
   usbg_send_read_response
   target_complete_ok_work
   usbg_release_cmd
   target_release_cmd_kref
   target_put_sess_cmd
   target_complete_ok_work

with the buffer allocated in usbg_send_read_response() and freed in
usbg_release_cmd() on the same worker pass. No malformed CDB and no fuzzing
is needed; the report appears 1.4 seconds after the gadget is bound.

How it was missed: two sibling commits from the same series,
c225d006a31949d673e646d585d9569bc28feeb9 and
3b2a52e88ab0c9469eaadd4d4c8f57d072477820, carry Cc: stable and are in both
trees as backports (929b69810eec and 0c3d544b61c6 on linux-6.12.y).
de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc carries no Cc: stable, so only the
BOT reference fix was left behind.

Versions requested: linux-6.12.y, linux-6.6.y.

Thanks,
Ibrahim Zain <zeroxjacks@gmail.com>
