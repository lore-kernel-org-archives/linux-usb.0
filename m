Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432796;
	b=2JRDnJhMSILxsrl1XUMS6otjz1tsWw8GvmXZ/lANo/QS5rsqmkRfRzlOfAPRxYp0jqII
	 LptKW0RvRajR2CfxZel5IK9wUvx16iSGiZQEv1wmmFgriFF3bWCEe1B0onz8sZDtrSHio
	 exCuP2QMzUJb7gq6ECo1V21PRbBG3Ktig49jRNZxFwW0XwPE2L4TZ+YAdgWiwxQejOoX1
	 N1icmS7agO4FT7N9kaoyRWN0r6CZIWKQFpzGZA0aDmXLDiyU2vZfI0MfepqzUSiNMOrHf
	 Q8N0Ni5gnztl5F78LHUNTofzc36Uvlyt8snPWpImtBwcfQRMG4s5UdW2DxpjHPR1Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432796;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=8+3Ufbf1ZDY61RdWcDvm54E9J3hxuqEPBtevHHz7xS8=;
	b=bLrdoPt/LXNwOJIF0VCSTORCoXkdb5wo+62GVbCyLQx+TNAidTcwvTTQBjTAbeQ+wj03
	 fp3YTQ6a/i89nrY+TiwxxgO1waj7fUjnpk5XG4BLk79VUdiwPdJ1m58N4voPeadI3WgT5
	 vbYOXVIzdcIQJmC8EOgyYQfxxLeX7TGM6TP+hsyzy1kounlgcePlKDqUxLGCnHsH/AXH1
	 mwaBmF3ZeLNycL4sfChz68u2JpJiMU+bm6jksci3tDbKWoitQQTYIh39v/yirGGEkt34I
	 wP1w0kunJP2JliYxL4aK2G5AeOQEcXFAVMoWocDrshmHXmi7w+kgp/IrpbmSEzZotlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p+v7uwv6;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F23606A31D;
	Wed, 16 Dec 2026 14:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p+v7uwv6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797432790; bh=8+3Ufbf1ZDY61RdWcDvm54E9J3hxuqEPBtevHHz7xS8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=p+v7uwv6vrWdTjd6WX/m5Ey5XjhOueObhyL1XeLU8IQx9vkT/j5Ou4KKM16XglH+E
	 64erFmqrYvXYGpRD9chkmK9Oauy3Z324pwGKOye/Meug1RQqBua6Vc6yLfAPC40Kgk
	 gSY/9G1/KeIO9cEAu8kclwTc9aLF0jk2YHedIFew=
Received: from localhost ([120.253.195.162])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id D4803EED; Wed, 16 Dec 2026 22:53:08 +0800
X-QQ-mid: xmsmtpt1797432788t8jk8jvmf
Message-ID: <tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+i4IxX22y06PvLCmfuvE9/Te7oMMdKicz7HCNe+NSnMPBvqhtbe
	 U2/G2KgCh9kIgBnHPCpkN2wrrk5+Tw8XWg0ASwURJpS8NjJCEDdmC6cNnZJJ3Ldlr8zCVE2mRRU1
	 8he5bMkx04nvkrKlqPShAwFWoe+yq08vXRxOdeWdGTbnex+2Ty/GUymPiHlVWzg9MY+FkqOVLt6x
	 rewcatoNu9JXGnM8iIt1b/TOQBZSn3ZCkiKEcJmTE9bYgIJ7aX2aQsrXidqCT3zS4eIgtEgsKTcx
	 DqFGnoYIxV9qhl3Yc8qrafaR5Ga+tsgnhDL0cTpB9Cq/TJUDucNtfcEPWYHpBRB566PUw1po2umW
	 i9QFOpWHaVXS0Hk45PThfIcrYonA/WPCZW7v2tTcT3Jj55al+aRA2U3ZVbZquEw+/TzCmBZ2JH7V
	 q8cbmskiFA1JvqZIT7wueovfIjfhqP2AH+fC9YBGVmI60B49CGIWZMBwzbY9DK06FW/f6bzfhL8S
	 rSgRy+I61RtFSdyOO1K0vSgd91sYTZPDZUh0J1RC5zjp9nVI7k/K7GR6X9tCvBxDXVn+UHP8GSBk
	 VambnjQDJK56TtMaJStfkYMVWdY7drmRVaio3f4fGnnIb7f+W4D8m1FcQdG/D5OjFW77G0FHV0jC
	 cuvqLACivcC2F65Imgp48FsjgD4lW5R4R9eRofBV8Cjfz+nL7Qdu4jPij07WVQg9ZlASZXSsZID7
	 ITTpOjvsIHH9XrArvS/4Ry4n2waH22b9mzp0VQYlv9O9W1Cf3NCLnSSJOBPQZ1AmR3s/NfG4yXvy
	 rnJXXmHvaQZ2+IgiB6R0xvuz1qIegHpv2qpHGbhUnAxZRIHPPrk3cFUewhUn4/sWm18N3wujIL0D
	 e3EZErHSeXFZZNXgOnPwE6ypogwYEsH8CFeQkIKztU6P2mi9AEzKvkqGsEn9FAINQZTpaJzvkGDV
	 1L7BTli9uV6Vp10s9ey180OY+CizczQ6Z3Uw0M7AZGyg1sRFRideKPLanAjhJZsXF9/pNhvxACyl
	 BR+EQGf+3CsDpFTcMmmdWW+ngP9sM2+LRCUq9b443V1mxxRzs6uyuUp3KuM5Ds2SaDnbB3HA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Mingxuan Guo <gmx472@qq.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 22:53:07 +0800
X-OQ-MSGID: <21549090054773e68a222943a001d637@qq.com>

Hi Vladyslav,

On a Xiaomi Pad 6 Pro (SM8475) running a 7.4-rc7-based kernel, we saw
the UCSI connector worker try to program the FSA4480 during resume
from deep sleep, while its GENI I2C adapter was still suspended.

    i2c-3: Transfer while suspended

    ucsi_handle_connector_change
      -> ucsi_partner_change
      -> typec_set_mode
      -> fsa4480_mux_set
      -> fsa4480_set
      -> regmap_write
      -> __i2c_transfer

We couldn't tell when the UCSI work had been queued. In our local
tree we moved the connector work and the delayed partner checks to
freezable workqueues, leaving command completions alone.

A cable insertion then exposed a second path to the same switch.
Our downstream qcom_battmgr driver has a separate worker that sets
the Type-C plug orientation. It still hit the same I2C warning even
though the UCSI worker ran after the adapter had resumed.

We moved that downstream worker to system_freezable_wq as well.
In one subsequent resume it started 27 ms after the adapter's
complete callback returned.

    Time (s)   Event
    46.939439  qcom_battmgr_cc_orientation_work queued
    49.031180  I2C adapter resume callback returned
    50.373920  I2C adapter complete callback returned
    50.396404  thaw_processes began
    50.401340  qcom_battmgr_cc_orientation_work started

The cable stayed connected in this run. The orientation was cached,
so we saw no new write to the FSA4480. This trace only shows the
ordering of the downstream worker. I haven't tested your v3 series.

You mentioned that client work queued just before suspend can still
run during device suspend. Would you consider a separate UCSI change
to put both the connector work and the delayed partner checks on
freezable workqueues?

Thanks,
Mingxuan

