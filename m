Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966316;
	b=GKy5TfWMN2CFTwnzfdird2Tzk3hj+ny4gP2haOa4jr4k2xdHWL6fuMaCd7sjIg8910WX
	 EFaG2EiqLZ18vkuEwiTiabWTIa912Qt+uRg5LKzIvl6HPR1Mt97JOdRMZiOsXAKRuesEa
	 OW0lwwwaGd0/hspQWyRsBSbG7jif+/cjmg9TlH55xT1Rjhbh1ecUDgXazsUrWWQY7zcov
	 6eFXyIx3KvRi2aM6dQyZbqX1c8lJKEzFlYO+veo3l0K5c/KjTCn68TE4NqqGEra2dCre4
	 41veUjfuYUZIgpOkDb4rASlU7YzXeQBnWeoJAZUvpJHNAqjx/Z4wxFgcQgCD1SyF1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966316;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=FA5Daa4IA53cvg7U2y8jDm9QizX33h9t6lewQrz/Wp4=;
	b=sR9bX0xkkUS2dntS49cIIdG6chs/PtXkGQD0Pgvjw227FpXmlshx+ATT5h0vFgGncDxP
	 i8XQvYlPJjnneq55U+PhAF71NX6k3NHlhf+kXy0o9LTHu18U8Zsvmtx1mEUHRse2HzfHc
	 ORc1OyP2g/IAKf76RDpKQOUWfyK2lR0lBkOH6Fiqq6Tqkx0DRKn4YlNtpknkW3iUWD7CZ
	 IvsN+XS4S8DM5sFvr6NL7/bDYmsDbI7AnlVW4q5/1jhJb9fR1Urwu/2oMdXRqBkYsak1X
	 NLwRupmKnmWeLDxIlMjEpfoN7guEhelP8+kvNTofoWA8Z7I5+V9+XbddQxB2DBRupcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=C3PJ5Bu4;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4047C606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4047C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=C3PJ5Bu4
DKIM2-Signature:  i=1; m=1; t=1797966307;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:1UNzS2eOBd9ukOFN5vVTtYWD4Jwk
   CQMUuxTAxFJFSRefDHKUolWqIDVMbey3JXQRSRwQ5woIyzyVPfN1N56PNvQ3MqDpZ8SW/rZ63hj
   EMA97R74i7eaDv3MALyG/R3IJHlQ2Tbq01DTSrgYEqKzTT+e1EmLB/cqllRQlB8+dPEVptK89Z4
   vap8g9u5WK5QFMSFTdmrdTiwFilYF0kCGMkUK6KqPXo9IAgFf149g5IaLwse/r+Zy3++B3B8SbS
   PfE+BndrGkrFZvR5ALJmgtjdvsePzUPVXnX09/q3l/HPZtbZ28i+xX7hzZa5KYqyaNXMUdH1xqj
   GDJrqRPXY6Uquw==;
Message-Instance:  m=1;
 h=sha256:
   I5Uhtz054z3+CfXCR1dbgKshejMGNKvPlfepiOdpkSg=:
   nwmb6aolZm19EzscX8kBrg3VBjngs703w9Q2qEMVjIs=,
  sha512:
   5b6U3Vmh21c13cASrq8DSHo3vdnq3wdcgHdLzPmMJ7pXrxTjpYc6FtZ3vCYM1/yFVFb9CrXYt+cWhih8DPWK7w==:
   pS1ci6tct5l/2SSmfAKU/aKiNjdt7OQQ6Texol5GL0BPrkT7PhZ4LIaUjSeVC2L40QcVCayXLXkB0iINLJJL4A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1797966304; x=1798571104;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=FA5Daa4IA53cvg7U2y8jDm9QizX33h9t6lewQrz/Wp4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=C3PJ5Bu4NgdT82h/H+bX16JYU3m9NRvZF7280Fja48VTp+PVnt53zlnNZHN6bsFM
	 w3x+fUtZgd39oPrWWV0lOA1vP1V3ayDG2ehx8pwQUShenDlHujmuWif4lkfB3tZ3r
	 RPwdxIsysQKqIOpx8cVXCU1aYuRdufMbeuIg3Rum4V2rbWXDuMluR0fwEKuE7xpV1
	 SO2GQZORxVmWdFNFnUVBubvyvfd1CyTX95XsQOLUtHSZvf1p1xsjbJB1VgjXn8dDt
	 oKJ443Xq7kLHyrTpbfJ5Df87MBTdR64qs8EMKAjsNb6U4srlxxKegGTAaA+Emz6VB
	 z1m+lRmPkm0wCwWu1Q==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1Mq1GE-1yAFK93CAk-00omAO; Tue, 22
 Dec 2026 20:05:03 +0100
Message-ID: <57ddc334-9794-4725-b332-73b23c611feb@oldschoolsolutions.biz>
Date: Tue, 22 Dec 2026 20:05:01 +0100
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
Subject: Re: [PATCH 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
To: =?UTF-8?Q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?=
 <ramonjesusmiranda@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-usb@vger.kernel.org
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>
 <ayJaXPETQI6dwiUv@black.igk.intel.com>
 <CAP08=V11seSLaG6fNcVEXyCyFJzpcijuj9pz_r-SMskww4334A@mail.gmail.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <CAP08=V11seSLaG6fNcVEXyCyFJzpcijuj9pz_r-SMskww4334A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ckOGYP6TqU/SnXJQAL9ahLQk9lUY7aZOzx5ATToVndgZt57y/hU
 RgIb8ytgB1uHOtWKJDTmlEOKQb8SOgESFMqb15VqrAJHe/hTN5gGgz/tBbLjh+KwZfK9OM8
 RwmWlg2uHGR5ySarckdfQmxBNrnvp5UtTCFTS9MZ6q2g385whJmhtQYgspjbg2iXQvHZH0b
 xPzIWl3bimexblat9O/Tg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:IkgCBp57884=;Z7UiNkxqiH0UZrnSqXwsLck06dr
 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

Hi Ram=C3=B3n, Heikki,

On 12/21/26 07:25, Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez wrote:
> On Sun, Dec 13, 2026 at 05:05:59PM +0100, Jens Glathe via B4 Relay wrote=
:
>> The Type-C controller replays the
>> current port state once it can acquire the retimer, so the first
>> notification then either updates the configuration in place or, for a
>> disconnected port, powers the retimer off as before.
> On the Surface Pro 11 this does not happen for a disconnected port, and
> with this patch the retimer stays powered.
>
> The firmware leaves conn_status 21/85/00 on both retimers at boot, with
> nothing plugged in. After probe the only call is ps883x_sw_set() with
> TYPEC_ORIENTATION_NONE; ps883x_retimer_set() is never called, so nothing
> puts the retimer in reset until something is plugged in and removed on
> that port.
>
> Measured with nothing connected (battery, screen off, idle):
> - retimer left on: 3.61 W awake, 0.6-4.3 W in s2idle
> - after a plug/unplug on that port (reset, supplies off): 2.02 W awake;
>   0.19-0.26 W in s2idle on earlier nights where that had happened

Thanks for the measurements, Ramon. That's a real regression from v1.

When probe sees CONN_STATUS_0_CONNECTION_PRESENT it leaves the retimer pow=
ered with in_reset =3D false, but retimer->orientation stays at its zero v=
alue, TYPEC_ORIENTATION_NONE. For an empty port, ucsi_glink only calls typ=
ec_set_orientation(NONE), and pmic_glink_altmode never sees a mode change,=
 so ps883x_retimer_set() is never called. ps883x_sw_set(NONE) then matches=
 the cached orientation and does nothing. Even if it didn't, it only write=
s the orientation bit and never resets.

I'd rather fix this in ps883x than add a timer or change pmic_glink. Both =
UCSI paths report TYPEC_ORIENTATION_NONE only when the connector is not co=
nnected. A port with a device attached at boot (for example boot from USB)=
 reports NORMAL or REVERSE and stays untouched. v2 therefore:

  * sets retimer->orientation from CONN_STATUS_0_ORIENTATION_REVERSED when=
 probe skips the reset, and
  * calls ps883x_reset() in ps883x_sw_set() when the orientation changes t=
o NONE.

On your SP11 the first NONE from ucsi_glink should then power both retimer=
s off right away. ps883x_reset() does nothing if the retimer is already in=
 reset, so the later SAFE path can't disable the supplies twice.

Since the logic of 1/2 changed, I'll drop the Tested-by and the Reviewed-b=
y/Acked-by tags from it. 2/2 is unchanged. v2 is on the way.

with best regards
Jens


