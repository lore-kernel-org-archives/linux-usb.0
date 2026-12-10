Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.16.66.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872739;
	b=m2RMhbfN3wqAn6U7QInzkBC4pe9ML/xMwd6J6YQaVa3qC18f7rLEcJbsYHzWwAoVCM5X
	 wQ1vQRq8L8WS+hHkhFAHSa8yziSFKH+YGwrFTwOylcvJrPcOETqRrFX8ehB29U975r/98
	 YknDZrbYVJNY8Exyg3VVUj711wVjzRbjppC/4IJp8izNxCihGbytxXG7A4HjuSDNqVZBO
	 Abt/fyZpNPwqN04PFDRyFWqD2rKyXAc6mPyMnsWBEEu4Z1XZZsX2SULQ44CWnTnVeOiqE
	 xJxqz9hc7IMSLwBDM2jqtRqfVc/K236woU0E0Bb4HSJWSFR5fC6B58Yft8Ous8GLoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872739;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=36FTMHC+KEAGznuwAgVRlOEMl+TaXvq8TN4si/ld0yQ=;
	b=SLYvDzzWKbl6q7084NlrT9IjaJIWEhLUDI6zYTY4nlE2SeQSFEERym6q9qHWAcj75Z5b
	 9esvjC7fKK+i7MYebrNqSkYWDJqPH8IQ0jFnZvGsh57fN7Ruv3uynOPw9zx1yhqoBJVMi
	 Pijs9gMCb/waS/vml7+n0zIXjOkmemzQnL4CPtuRkAte7CUPHkrVZSJCVjYU7oOvREPwp
	 cv5h6TnvrKefmNTC3sFnnmfhrr3FABjDPlrX6cQgJtDDw46x0F+pR+fwBV058MudHhmLF
	 qSC6u6/uLOGz+YR0vrrppDcu7zBjzAO8/nytRh0jzBpZJDd4X61mA3YqIwzyQEC150Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kvillage-school.jp;
	spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=fC+bZN0a;
	arc=none smtp.remote-ip=160.16.66.31
Received: from blh4s.4307087.manager.combzmail.jp (blh4s.4307087.manager.combzmail.jp [160.16.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AF1606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kvillage-school.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=fC+bZN0a
Received: by blh4s.4307087.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jlHwq4N6tz1N; Thu, 10 Dec 2026 03:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796872447; x=1796901247;
 bh=36FTMHC+KEAGznuwAgVRlOEMl+TaXvq8TN4si/ld0yQ=;
 b=fC+bZN0aJF8mZM/8AkmISCJl8c6Zdyer8HKiyuMtGEAzFlpqDXECDlb9/WlJl/LXteQbG+N6a
 yv47c+LT3wbD0g/X4JBQSvKCqWYiH/VQD/IALo3uCIgOIgwqLiwtbTej7cN7GI8MrlkFv3LbdAs
 P4zTfWCdaUr7NYl77iziJ2BJnzSmGY6PML1UoOGDQkKpX8sg1Tnav4QOCIvQuj1sTke5oyCPTdv
 J4ikIGq9LwpAkTskQE20bs4KVmNaMEIJvv78VcUhqfAAU3l/p4G6iV4cXVCyxOvLj6Xn9ZPnmLr
 mdxvHJbLPa4AKHFtPtdfFR9CJFGk1maKBgnogTx301ew==
Content-Transfer-Encoding: base64
X-Listid: Publication-4a2f88e5b2214188b3b74e5790803b10
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 53bude27dn437eaa70628e1b0ea2c39c7f0x26c4f92cb310ib44efbbl-9c32070b281c
From: =?UTF-8?B?5qCq5byP5Lya56S+SyBWaWxsYWdl?= <info@kvillage-school.jp>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?B?6Z+T5Zu96Kqe5pWZ5a6k44Gu44Kq44O844OK44O8?=
 =?UTF-8?B?5Yuf6ZuG?=
Message-ID: <1uXtnAsOKMBLCwfmoEi3WK-1796872332722@kvillage-school.jp>
Date: Thu, 10 Dec 2026 03:12:12 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOOBiuS4luipseOBq+OBquOCiuOBvuOBmeOAggrjgIAK44CA5paw44Gf44Gq5LqL5qWt
5bGV6ZaL44KS44GK6ICD44GI44Gu57WM5Za26ICF5qeY44G4CgrjgIDjgIzluILloLTjga/mgKXm
iJDplbfDl+WwkeertuWQiMOX5LiK5aC05LyB5qWt44GM6YGL5Za244CNM+aLjeWtkOaPg+OBo+OB
nwogIOmfk+WbveiqnuaVmeWupOOBruODleODqeODs+ODgeODo+OCpOOCuuiqrOaYjuS8muOCkuOB
lOahiOWGheeUs+OBl+S4iuOBkuOBvuOBmeOAggoK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuOAgOOCquODs+OD
qeOCpOODs+mWi+WCrArjgIDjgIDjgIAxMuaciDI35pel77yI5pel77yJMTQ6MDDvvZ4xNTowMAoK
44CA4peG44CA6Z+T5Zu96Kqe44OW44O844Og44KS5ZGz5pa544Gr44CB5YWI6KGM6ICF5Yip55uK
44Go5a6J5a6a5Y+O55uK44KSCuOAgArjgIDjgIDjgIDml6XmnKzmnIDlpKfntJrjga7pn5Plm73o
qp7jgrnjgq/jg7zjg6sK44CA44CA44CA4oCdSyBWaWxsYWdlIOmfk+WbveiqnuKAnQoKCuOAgOKA
u+OAgOOCquODvOODiuODvOanmOOBq+mfk+WbveiqnuOChOalreeVjOefpeitmOOBquOBqeOBr+S4
jeimgeOBpwrjgIDjgIDjgIDmnKrntYzpqJPjgYvjgonplovmpa3jgZnjgovjgZPjgajjgYzjgafj
gY3jgb7jgZnjgIIKCgrjgIDil4bjgIDjgrvjg5/jg4rjg7zjga7oppbogbTkuojntITjga/jgZPj
gaHjgokK44CA44CA44CAaHR0cHM6Ly9rLXZpbGxhZ2UtbGVzc29uLmpwL3NlbWluYXIvCgrilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIEK44CACuOAgOmfk+WbveiqnuOBruWtpue/kualreeVjOOBr+OAgUstUE9Q44O7
6Z+T5Zu944OJ44Op44Oe5Lq65rCX44Gu5b2x6Z+/44GnCuOAgOaApeaIkOmVt+OBl+OBpuOBhOOB
vuOBmeOAggoK44CA44Gd44Gu5Lit44Gn44KCSyBWaWxsYWdl6Z+T5Zu96Kqe44Gv44CBCuOAgOad
seiovOODl+ODqeOCpOODoOS4iuWgtOS8gealreOCsOODq+ODvOODl+OBruODluODqeODs+ODieWK
m+OBqOmbhuWuouWKm+OCkuiDjOaZr+OBq+OAgQoK44CA55Sf5b6S5pWwMTUsMDAw5Lq644O75pyI
6ZaT44Gu5ZWP5ZCI44Gb5pWwMSw1MDDku7bjgpLotoXjgYjjgosK44CA5pel5pys5pyA5aSn44Gu
6Z+T5Zu96Kqe5pWZ5a6k44Gn44GZ44CCCuOAgArjgIAyNOW5tDXmnIjjgb7jgafjgavplovmoKHj
gZfjgZ/jgIHnm7TllrbjgZnjgosxOeagoeiIjuOBp+OBr+m7kuWtl+WMluOCkumBlOaIkOOBl+OA
gQrjgIDlho3nj77mgKfjga7pq5jjgYTlronlrprjgZfjgZ/jg5Pjgrjjg43jgrnjg6Ljg4fjg6vj
ga7mp4vnr4njgavmiJDlip/jgZfjgb7jgZfjgZ/jgIIK44CACuOAgOOBneOBl+OBpuOAgeOBk+OB
ruOCv+OCpOODn+ODs+OCsOOBp+ODnuODvOOCseODg+ODiOOCt+OCp+OCouOCkuS4gOawl+OBq+aL
oeWkp+OBl+OBpgrjgIDnq7blkIjku5bnpL7jgpLlnKflgJLjgZnjgovntYzmuIjmgKfjgpLjgoLj
gaTkuovmpa3jgbjjgajmiJDplbfjgZXjgZvjgovjgbnjgY/jgIEKCuOAgOODleODqeODs+ODgeOD
o+OCpOOCuuWKoOebn+W6l+OCkuWLn+mbhuOBmeOCi+mBi+OBs+OBqOOBquOCiuOBvuOBl+OBn+OA
ggrjgIDpn5Plm73oqp7jgrPjg5/jg6Xjg4vjg4bjgqPjgpLjgZHjgpPlvJXjgZnjgovnp4HjgZ/j
gaHjgajjgIEK44CA5LqL5qWt44Gu5ouh5aSn44KS5YWx5Ym144GX44Gm44GE44GN44G+44Gb44KT
44GL77yfCuOAgArjgIDku4rjgZPjga7jgr/jgqTjg5/jg7PjgrDjgafjga7liqDnm5/jga/jgIEK
44CA5LuW44Gr44Gv44Gq44GE54m55Yil44Gq5oiQ6ZW35qmf5Lya44KS5b6X44KJ44KM44KL44OB
44Oj44Oz44K544Gn44GZ44CCCgrjgIDmlrDopo/kuovmpa3jgpLjgYrogIPjgYjjgafjgZfjgZ/j
gonjgZzjgbLjgIHjgZToppbogbTjgY/jgaDjgZXjgYTjgIIKCgrilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIEK5pys44Oh44O844Or44GM5LiN6KaB44Gu5pa544Gr44Gv5aSn5aSJ5aSx56S844GX
44G+44GX44Gf44CCCuS7iuW+jOOBlOahiOWGheOBjOS4jeimgeOBqumam+OBr+OAgeS4i+iomFVS
TOOBq+OBpuOCiOOCiuaJi+e2muOBjeOCkuaJv+OBo+OBpuOBhOOBvuOBmeOAggpodHRwczovL2st
dmlsbGFnZS1sZXNzb24uanAvbWFpbC8K4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuagquW8
j+S8muekviBLIFZpbGxhZ2UK5p2x5Lqs6YO95paw5a6/5Yy66KW/5paw5a6/Mi00LTEg5paw5a6/
TlPjg5Pjg6s3RgrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEKCg==
