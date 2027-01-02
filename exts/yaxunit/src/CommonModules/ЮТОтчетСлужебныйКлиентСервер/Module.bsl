//©///////////////////////////////////////////////////////////////////////////©//
//
//  Copyright 2021-2024 BIA-Technologies Limited Liability Company
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//
//©///////////////////////////////////////////////////////////////////////////©//

#Область СлужебныйПрограммныйИнтерфейс

Функция УникальныеТеги(Модуль, Набор, РезультатТеста) Экспорт
	
	Теги = ЮТКоллекции.ОбъединитьМассивы(Модуль.Теги, Набор.Теги, РезультатТеста.Теги);
	Возврат ЮТСтроки.УникальныеСтроки(Теги);
	
КонецФункции

// Возвращает лог исполнения теста одним текстом для вывода в отчет.
// Лог теста включает и записи из описаний его ошибок, поэтому лог ошибок отдельно выводить не нужно.
//
// Параметры:
//  РезультатТеста - см. ЮТФабрика.ОписаниеИсполняемогоТеста
//
// Возвращаемое значение:
//  Строка - Записи лога, разделенные переводом строки. Пустая строка, если записей нет
Функция ТекстЛога(РезультатТеста) Экспорт
	
	Лог = ЮТКоллекции.ЗначениеСтруктуры(РезультатТеста, "Лог", Новый Массив());
	Текст = СтрСоединить(Лог, Символы.ПС);
	
	Возврат СтрЗаменить(Текст, Символы.ВК + Символы.ПС, Символы.ПС);
	
КонецФункции

#КонецОбласти
